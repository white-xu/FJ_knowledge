# D.5.f-支持手簿升级算法板linux驱动功能

## 1. 需求结论

本次 PRD 刷新后，`rk3588 linux img` 升级逻辑的核心口径已经变化：

1. 不再以“查询算法板当前保留的 `img` 文件名”作为版本判断依据。
2. 改为由接口板先检查共享目录 `/data/mmc2/rk3588_share` 中是否已有 `a4-v10-r2112-*.img`。
3. 接口板根据“本地固件目录 `/data/etc/ota/firmware/RK3588` 中的 `.img`”与“共享目录中的 `.img`”是否一致来决定是否重新投递。
4. RK3588 侧职责收敛为：
   - 接收升级命令
   - 检查共享目录文件存在
   - 依据文件名中的 MD5 校验完整性
   - 拷贝到 `/userdata/update.img`
   - 执行 `update ota /userdata/update.img`
5. 接口板在 `deb` 升级成功后，需要把 `/data/mmc2/rk3588_share` 中的 `.deb` 升级包全部删除。
6. `deb` 和 `img` 都处理结束后，仍由接口板统一触发 `reboot -f`。

因此，更新后的最小改动方案应为：

1. 保留现有 `deb` 升级主干不变。
2. 在接口板 `fjservice/lidar` 中新增“共享目录 `.img` 自检与清理”逻辑。
3. 删除 Plan 中“查询算法板当前保留 img 文件名”和“RK3588 保留最新 img 供下次比版本”的设计前提。
4. RK3588 侧仅新增一个新的 `img` 升级命令，不再需要新增“查询当前 img 文件名”的命令。
5. 接口板侧需要在 `deb` 分支补一段“升级成功后清空共享目录 `.deb`”的收尾逻辑。

## 2. 当前代码事实

### 2.1 现有 deb 升级链路已经完整

接口板现有 RK3588 `deb` 升级链路已经跑通：

1. [fj_lidar.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.c#L259) 的 `LIDAR_get_rk3588_version()` 通过板间命令 `0x0103` 获取 RK3588 当前应用版本。
2. [fj_lidar.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.c#L478) 的 `LIDAR_get_local_firmware_file()` 已支持按后缀在 `/data/etc/ota/firmware/RK3588` 查找唯一固件文件。
3. [fj_lidar.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.c#L781) 的 `LIDAR_rk3588_deb_upgrade()` 已实现：
   - 获取 RK3588 当前应用版本
   - 查找本地唯一 `.deb`
   - 用“文件名包含当前版本号”判断是否跳过
   - 复制到共享目录
   - 通知 RK3588 执行 `deb` 升级

算法板现有执行端也已具备 `deb` 升级能力：

1. [communication_module.hpp](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services/src/communication/communication_module.hpp) 已定义 `0x0103/0x0104/0x0105`。
2. [communication_module.cpp](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services/src/communication/communication_module.cpp) 已实现 `.deb` 文件存在性校验、文件名 MD5 提取、`md5sum` 校验和 `dpkg -i --force-overwrite`。

### 2.2 新 PRD 改掉了 img 版本判断依据

旧 Plan 假设的“算法板保留最新 `img`，接口板查询该文件名后比版本”已经不成立。  
新 PRD 明确要求接口板先检查共享目录 `/data/mmc2/rk3588_share`：

1. 没有 `a4-v10-r2112-*.img` 时，直接升级。
2. 只有 1 个时，比对它与 `/data/etc/ota/firmware/RK3588` 中本地 `.img` 是否一致：
   - 一致则退出本次升级
   - 不一致则先删共享目录旧文件，再启动升级
3. 有 2 个及以上时，删共享目录全部 `a4-v10-r2112-*.img` 后再启动升级。

这意味着版本检查责任完全落在接口板，不再依赖 RK3588 本地状态查询。

### 2.3 RK3588 侧仍需要最小新能力

虽然版本判断口径改变了，但 RK3588 侧仍必须新增一个 `img` 升级处理命令，因为现有 `0x0104` 明确绑定 `.deb`：

1. 现有 `.deb` 逻辑按 `.deb` 提取文件名中的 MD5。
2. 现有 `.deb` 逻辑固定执行 `dpkg -i --force-overwrite`。
3. 新 PRD 要求 `.img` 流程执行 `update ota /userdata/update.img`。

因此：

1. 不能复用旧 `0x0104` 直接承载 `.img` 升级。
2. 但也不需要新增“查询 RK3588 当前 img 文件名”的命令。
3. 最小改法是仅新增一个“通知 RK3588 执行 linux img 升级”的命令字。

### 2.4 当前统一重启设计仍然成立

PRD 仍要求：

1. `update ota` 完成后不会自动重启。
2. `deb` 与 `img` 都处理结束后统一 `reboot -f`。

所以当前代码里“deb 升级完成后立即重启”的调度方式仍需保持为“组合流程结束后统一重启”，这一点不变。

## 3. 更新后的实施方案

### 3.1 总体方案

建议按“接口板控制共享目录状态 + RK3588 执行 img 升级”的方式实现：

1. 接口板继续保留现有 `deb` 升级流程。
2. 接口板新增共享目录 `.img` 文件检查、比对、清理逻辑。
3. 接口板在需要时把本地 `.img` 拷入共享目录，并通过新串口命令通知 RK3588 升级。
4. RK3588 新增 `img` 升级命令处理：
   - 检查共享目录 `.img` 是否存在
   - 校验文件名中的 MD5
   - 拷贝为 `/userdata/update.img`
   - 执行 `update ota /userdata/update.img`
5. 接口板在 `deb`/`img` 都处理结束后统一通知 RK3588 重启。

### 3.2 接口板推荐控制流程

#### deb 分支

1. 保持现有 `deb` 升级逻辑不变。
2. 继续通过 `0x0103` 获取 RK3588 应用版本。
3. 继续按“文件名包含当前版本号”判断是否跳过。
4. 当 `deb` 升级执行成功后，接口板立即删除 `/data/mmc2/rk3588_share` 中全部 `.deb` 文件，避免共享目录残留旧应用包。

#### img 分支

1. 在 `/data/etc/ota/firmware/RK3588` 查找唯一 `a4-v10-r2112-*.img`。
2. 在共享目录 `/data/mmc2/rk3588_share` 统计匹配的 `a4-v10-r2112-*.img` 文件数量。
3. 按 PRD 分三种情况处理：
   - `0` 个：直接启动升级
   - `1` 个：比对共享目录文件名与本地文件名是否完全一致
   - `>=2` 个：删除共享目录中所有匹配 `.img`
4. 需要升级时：
   - 先删除共享目录旧 `.img`
   - 将本地 `.img` 拷贝到共享目录
   - 发送新的板间命令，命令载荷带 `.img` 文件名
5. `img` 命令 ACK 成功后，标记 `img_upgrade_done = DONE`。

#### 统一调度

1. 先执行 `deb` 判断/升级。
2. 再执行 `img` 判断/升级。
3. 若两者都跳过，则整个流程返回“无需升级”。
4. 若任一升级已执行成功，则最终统一发送 `reboot -f` 命令。

### 3.3 RK3588 推荐执行流程

1. 收到新的 `img` 升级命令后，从共享目录 `/var/www/html/fjslam_data/rk3588_share` 读取指定 `.img`。
2. 若文件不存在，返回失败 ACK。
3. 从文件名中提取 MD5 值并对文件做 `md5sum` 校验。
4. 校验通过后，复制到 `/userdata/update.img`。
5. 执行 `update ota /userdata/update.img`。
6. 根据返回值向接口板回 ACK 成功/失败。

注意：

1. 新 PRD 未再要求 RK3588 保留“当前最新 img 文件名”用于下次判断。
2. 因此不应再把“备份最新 img 到固定目录并提供查询接口”作为必要方案。
3. 是否保留共享目录原始 `.img` 文件，由接口板按下次升级时的清理规则处理。

## 4. 受影响文件与改动目的

### 4.1 接口板

#### 文件 1

[fj_lidar.h](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.h)

改动目的：

1. 新增 linux `img` 升级命令字定义。
2. 如有必要，补充 `img` 升级等待超时定义。

#### 文件 2

[fj_lidar.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.c)

改动目的：

1. 新增本地 `.img` 文件查找函数。
2. 新增共享目录 `a4-v10-r2112-*.img` 文件统计函数。
3. 新增共享目录 `.img` 文件名比对与清理函数。
4. 新增共享目录 `.deb` 清理函数，用于 `deb` 升级成功后的目录收尾。
5. 新增“通知 RK3588 执行 img 升级”函数。
5. 更新组合升级主流程：
   - 保留 `deb` 分支
   - 追加 `img` 分支
   - 流程末尾统一 `reboot`
6. 更新 `deb` 分支，在 `deb` ACK 成功后删除共享目录中的 `.deb` 文件。
7. 顺手补强错误日志，把 `opendir()` 失败时的 `errno/strerror(errno)` 打出来，避免再次出现“目录明明存在但日志只说打不开”的排查盲区。

#### 文件 3

[fj_api.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/fj_api.c)

改动目的：

1. 仅在上层 OTA 入口需要显式触发 `rk3588_app_upgrade()` 时才需要改。
2. 若当前已由既有升级线程调用，则无需修改。

### 4.2 算法板

#### 文件 4

[communication_module.hpp](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services/src/communication/communication_module.hpp)

改动目的：

1. 新增一个 linux `img` 升级命令字。
2. 删除旧 Plan 中“查询当前 img 文件名”相关设计要求。
3. 补充新的处理函数声明。

#### 文件 5

[communication_module.cpp](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services/src/communication/communication_module.cpp)

改动目的：

1. 新增 linux `img` 升级处理函数。
2. 复用现有文件存在性校验、文件名 MD5 解析与校验逻辑。
3. 执行：
   - 共享目录文件检查
   - 拷贝到 `/userdata/update.img`
   - `update ota /userdata/update.img`
4. 在 `msgProc()` 中接入新的 `img` 升级命令分发。
5. 不再实现“查询当前保留 img 文件名”的命令处理。

## 5. 关键设计点

### 5.1 接口板要按文件名模式处理共享目录，而不是盲目覆盖

新 PRD 已经把共享目录治理规则写死：

1. 共享目录没有 `a4-v10-r2112-*.img` 时，直接升级。
2. 共享目录有 1 个时，比文件名是否与本地 `.img` 一致。
3. 共享目录有多个时，先清空后再升级。
4. `deb` 升级成功后，共享目录中的 `.deb` 包必须被全部清空。

因此接口板不能再只做“无脑复制覆盖”，必须先扫描共享目录。

### 5.2 共享目录文件名比较应做“完整文件名一致”判断

PRD 原文要求比较两个目录下的 `a4-v10-r2112-版本号-日期-*.img` 是否一致。  
结合现场运维习惯，最稳妥的实现是：

1. 直接比较完整文件名是否完全相同。
2. 不只比版本号。

这样可以把“版本相同但 MD5 不同”的情况也识别出来。

### 5.3 接口板开机升级时要重点防御目录时序问题

最近现场日志已出现：

1. `Cannot open directory /data/etc/ota/firmware/RK3588`

这说明开机升级流程存在目录时序或挂载时序不稳定问题。  
因此实施时建议一起补上：

1. `opendir` 失败日志打印 `errno`
2. 必要时在开机升级入口增加一次目录存在性重试

否则即便业务逻辑正确，也会在上电早期因为目录未就绪而误报升级失败。

## 6. 风险与后续建议

### 6.1 当前最大风险

开机升级路径的目录时序问题还没有在 PRD 中闭环：

1. PRD 规定了要从 `/data/etc/ota/firmware/RK3588` 读包。
2. 但未说明开机多早触发检查、目录何时保证可用。
3. 如果继续沿用当前上电触发时机，仍可能复现“目录存在但当时打不开”的问题。

### 6.2 还需要确认的工程点

1. 共享目录 `.img` 清理范围是否只限 `a4-v10-r2112-*.img`，还是也要处理异常临时文件。
2. 共享目录 `.deb` 清理范围是否应为“全部 `.deb` 文件”还是“仅 RK3588 应用 `.deb` 文件”。
3. `update ota /userdata/update.img` 返回成功后，RK3588 是否还需要显式 `sync`。
4. 若 `deb` 升级成功但 `img` 升级失败，最终是否允许保留已升级的 `deb` 并返回整体失败。

### 6.3 建议的验证重点

1. 共享目录无 `.img` 时，能否完成完整升级。
2. 共享目录已有同名 `.img` 时，是否正确跳过。
3. 共享目录已有不同名 `.img` 时，是否先删旧包再升级。
4. 共享目录有多个 `.img` 时，是否全部清理后再升级。
5. `deb` 升级成功后，共享目录中的 `.deb` 是否被全部删除。
6. `opendir(/data/etc/ota/firmware/RK3588)` 失败时，日志是否能打印明确 `errno`。
7. `deb` 与 `img` 混合场景下，是否只在最后统一重启一次。
