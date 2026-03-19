# D.5.b-支持手簿升级算法板应用App功能

## 1. 需求结论

本需求应按你最新约束理解为：

1. 忽略 RK3588 当前那套“共享目录传 `.deb` + `0x0104` 通知安装”的既有升级实现，不把它作为本次方案主体，但保留原流程代码不删除。
2. 要迁移的是 RK3588 网页端现有“上传升级包并执行升级”的完整业务语义。
3. 最终落地链路应为 `手簿 App -> 接口板 fjservice/ota -> 接口板到算法板传包/发命令 -> RK3588 复用网页升级核心逻辑`。

因此，本需求的最小正确方案不是“手簿把 `.deb` 转给 RK3588 安装”，而是：

1. 手簿仍复用接口板现有 OTA 主流程把 `update.zip` 下载到 SC206E。
2. 接口板将网页升级所需的完整升级包原样中转到 RK3588。
3. RK3588 不再走旧 `io_services` 的 `deb` 安装分支，而是新增一个非网页入口去调用与网页相同的升级核心逻辑。
4. 接口板负责把算法板升级任务的最终结果映射回手簿现有 OTA 状态上报链路，细分升级阶段和失败原因只保留在日志中。

## 2. 当前代码事实

### 2.1 接口板 OTA 主流程已存在

接口板侧 `fjservice/ota` 已经具备完整的“手簿下载到本机并向手簿回传进度”的骨架：

1. [fj_ota.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/ota/fj_ota.c#L56) 的 `handle_Firmware_ota_proc()` 负责解析手簿下发的 IP、端口、MD5、文件名、文件大小。
2. [fj_ota.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/ota/fj_ota.c#L251) 的 `ota_thread_entry()` 负责调用 `fj_execute ota_on` 下载文件，并在下载期间基于文件大小计算进度。
3. [fj_ota.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/ota/fj_ota.c#L770) 的 `fj_upgrade_report_result()` 已负责向手簿上报升级结果。

这说明“手簿到接口板”的传输与状态回传能力不需要重做，应该直接复用。

### 2.2 网页升级算法板的真实逻辑已明确

网页升级并不是单纯上传一个 `.deb` 然后安装，它是一个 `update.zip` 驱动的完整升级流程：

1. 前端上传页 `Upload.3cfec686.js` 只接受 `.zip`，并固定把文件名作为 `update.zip` 上传到 `/upload_file.php`。
2. [upload_file.php](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/rootfs_data/rk3588/r2112/var/www/html/upload_file.php) 会把上传文件落到 `/var/www/html/upload/`。
3. `fjslam_api` 暴露了 ROS 服务 `software_update`，服务定义在 [SoftwareUpdate.srv](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/lidar-code/src/fjslam_msgs/srv/SoftwareUpdate.srv)。
4. [fjslam_status.h](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/lidar-code/src/fjslam_api/include/fjslam_api/fjslam_status.h#L29) 定义了 `UPDATE_UPLOAD=1`、`UPDATE_UPDATE=2`、`UPDATE_VERSION=3`。
5. [fjslam_api.cpp](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/lidar-code/src/fjslam_api/src/fjslam_api.cpp#L1031) 的 `SoftwareupdateCallback()` 中：
   - `op=1` 时读取 `/var/www/html/upload/update.zip`
   - 解压到 `SCAN_UPDATE_PATH/fjslam_update`
   - 校验升级包内是否包含 `.deb` 和 `.bin`
   - 回传版本、时间、大小和说明信息
6. 同一函数在 [fjslam_api.cpp](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/lidar-code/src/fjslam_api/src/fjslam_api.cpp#L1113) 的 `op=2` 分支中，会继续：
   - 处理 `.img` 固件 OTA
   - 触发 MCU `.bin` 升级
   - 调用 `vehicle_ota.sh` 安装 `.deb`
   - 最终执行 `RebootDev()`

结论很明确：网页升级的业务单元是“`update.zip` + `software_update` 服务”，不是“只安装 `.deb`”。

### 2.3 旧的 RK3588 `deb` 升级链路不应作为本次主体

接口板侧虽然已有：

1. [fj_lidar.h](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.h#L74) 定义的 `LIDAR_CMD_INFORM_UPGRADE = 0x0104`
2. [fj_lidar.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.c#L490) 的共享目录拷包能力
3. [fj_lidar.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.c#L278) 的板间通知能力
4. [fj_lidar.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.c#L659) 的 `LIDAR_rk3588_app_upgrade()`

但这套链路依赖的是旧的“单 `.deb` 包升级”模型。它没有承接网页升级里的 `update.zip` 解压、`.img` OTA、MCU `.bin` 升级和升级说明展示，因此只能参考其“板间传包和发命令”的实现方式，不能直接作为本次需求的最终方案。

## 3. 建议实施方案

### 3.1 总体方案

建议采用“复用接口板 OTA 主流程 + 新增算法板网页升级桥接链路”的方案：

1. 手簿继续按现有 OTA 协议把算法板 `update.zip` 下发给接口板。
2. 接口板下载完成并校验通过后，不执行本机升级，而是把该文件按网页语义转交给 RK3588。
3. 接口板把文件放入两板共享目录，由 RK3588 侧接收并搬运到 `/var/www/html/upload/update.zip`。
4. RK3588 收到新的板间升级命令后，内部调用与网页完全相同的 `SoftwareupdateCallback()` 核心逻辑，按顺序完成 `op=1` 和 `op=2`。
5. RK3588 把执行成功或失败反馈给接口板，接口板继续复用手簿 OTA 结果上报。

### 3.2 为什么要这样拆

这样做有三个直接好处：

1. 手簿到接口板的下载协议、进度上报、取消下载机制全部复用，不改手簿大框架。
2. RK3588 真正复用的是网页升级能力本身，而不是旁边另一套历史升级路径，符合你的要求。
3. 后续网页升级和手簿升级将共用同一套算法板升级核心，避免两套升级行为继续分叉。

## 4. 推荐的控制流程

### 4.1 下载阶段

1. 手簿发起现有 `OTA_REQUEST`。
2. 接口板 `handle_Firmware_ota_proc()` 保存升级上下文。
3. `ota_thread_entry()` 继续用现有 `fj_execute ota_on` 下载文件到接口板目录。
4. 下载过程中继续按现有机制上报下载进度。

### 4.2 板间转发阶段

1. 当接口板确认文件下载完成且 MD5 校验成功后，按 PRD 约定将该文件视为“算法板网页升级包”。
2. 接口板把该 `update.zip` 复制到 `/data/mmc2/rk3588_share/`，建议统一命名为 `update.zip` 或在拷贝后由 RK3588 重命名为 `update.zip`。
3. 接口板通过板间串口发送新的“触发网页升级”命令给 RK3588。

这里不建议继续复用 `0x0104` 的旧含义，因为 PRD 已明确要求新增板间命令字，语义应明确表示“按网页升级逻辑处理共享目录中的 `update.zip`”。

### 4.3 RK3588 执行阶段

1. RK3588 新命令处理函数把共享目录中的升级包搬运到 `/var/www/html/upload/update.zip`。
2. 由后端代码直接调用升级核心函数，先执行一次 `SoftwareUpdate(op=1, filename="update")` 等效逻辑。
3. 如果解压和包内容校验通过，再执行 `SoftwareUpdate(op=2, filename="")` 等效逻辑。
4. 升级过程中保留网页逻辑里的：
   - `.img` OTA
   - MCU `.bin` 升级
   - `vehicle_ota.sh` 安装 `.deb`
   - 重启动作

### 4.4 结果回传阶段

1. RK3588 将升级成功或失败通过板间命令回传接口板。
2. 接口板把 RK3588 结果映射为手簿既有 OTA 结果。
3. 升级细节和失败原因不要求回传手簿，只需要在 RK3588 和接口板日志中保留完整记录。

## 5. 受影响文件

### 5.1 接口板

#### 文件 1

[fj_ota.h](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/ota/fj_ota.h)

改动目的：

1. 增加升级目标类型字段，区分“接口板本机升级”和“算法板网页升级”。
2. 增加算法板升级任务的简化结果状态定义，满足“成功/失败”回传即可。

#### 文件 2

[fj_ota.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/ota/fj_ota.c)

改动目的：

1. 在下载完成后新增算法板升级分支。
2. 调用板间传包与触发接口，而不是继续走接口板本机升级逻辑。
3. 将 RK3588 的升级成功、失败状态映射回手簿 OTA 状态机。

#### 文件 3

[fj_lidar.h](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.h)

改动目的：

1. 新增一个明确的“网页升级触发”命令字，不复用旧 `0x0104`。
2. 增加接口板对 RK3588 升级结果回执的定义，粒度保持为成功/失败即可。

#### 文件 4

[fj_lidar.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.c)

改动目的：

1. 复用现有共享目录拷包基础能力，但改为面向 `update.zip`。
2. 新增“通知 RK3588 按网页升级逻辑执行”的发送函数。
3. 接收 RK3588 升级结果并提供给 OTA 模块读取。

### 5.2 算法板

#### 文件 5

[communication_module.hpp](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services/src/communication/communication_module.hpp)

改动目的：

1. 新增一个板间命令字，专门用于“共享目录中的网页升级包执行”。
2. 定义最小回传状态码，满足成功/失败即可。

#### 文件 6

[communication_module.cpp](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services/src/communication/communication_module.cpp)

改动目的：

1. 新增该命令的处理函数。
2. 从共享目录取到升级包并搬运到 `/var/www/html/upload/update.zip`。
3. 调用网页升级核心逻辑并回传执行成功或失败。

#### 文件 7

[fjslam_api.cpp](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/lidar-code/src/fjslam_api/src/fjslam_api.cpp)

改动目的：

1. 将 `SoftwareupdateCallback()` 中与传输层无关的升级核心逻辑抽成可复用内部函数。
2. 保留网页入口继续走原服务接口。
3. 给 `io_services` 或其他本地调用者暴露一个“无前端依赖”的内部调用入口，确保网页和手簿共用同一升级实现。

#### 文件 8

[SoftwareUpdate.srv](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/lidar-code/src/fjslam_msgs/srv/SoftwareUpdate.srv)

改动目的：

1. 原则上不必改。
2. 仅作为网页现有服务契约参考。

#### 文件 9

[upload_file.php](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/rootfs_data/rk3588/r2112/var/www/html/upload_file.php)

改动目的：

1. 大概率不改。
2. 仅用于确认网页升级包标准落点是 `/var/www/html/upload/update.zip`。

## 6. 关键设计点

### 6.1 包格式

本需求应以网页当前接受的 `update.zip` 为准，不应退化成只传 `.deb`。

理由：

1. 网页逻辑已显式依赖 `.zip`。
2. 升级流程里除 `.deb` 外还包含 `.img`、`.bin`。
3. 如果手簿侧只传 `.deb`，那就不再是“复用网页升级逻辑”，而是另起一套变种逻辑。

### 6.2 RK3588 侧复用方式

不建议在 `io_services` 里重新复制一套解压、找包、校验、升级代码。推荐方式是：

1. 把 `SoftwareupdateCallback()` 内部的 `op=1`、`op=2` 主体拆成独立函数。
2. 网页服务和板间命令都调用这组内部函数。

这样比“在 `io_services` 重新写一遍网页升级逻辑”更稳。

### 6.3 状态映射

根据最新 PRD，手簿不需要展示 RK3588 细分升级阶段和失败原因，因此状态设计应尽量收敛：

1. 手簿到接口板的下载阶段继续复用现有 OTA 下载进度上报。
2. RK3588 执行网页升级逻辑期间，不要求把内部阶段细分回传到手簿。
3. 接口板在收到 RK3588 最终结果后，只需要上报升级成功或失败。
4. 详细失败原因保留在 SC206E `fjservice` 和 RK3588 `fjslam_api/io_services` 日志中。

## 7. 需求缺口与风险

### 7.1 当前 PRD 还缺的定义

1. 仍未说明接口板如何识别“这是接口板包”还是“这是算法板网页升级包”。
2. 仍未说明升级成功后由 RK3588 自主重启还是由接口板二次下发重启命令。

### 7.2 工程风险

1. `fjslam_api` 在 `op=2` 中不仅升级应用，还涉及 `.img` 和 MCU 升级，实际影响范围大于“App 升级”字面含义，PRD 需要确认这是否符合预期。
2. `SoftwareupdateCallback()` 当前实现强依赖固定目录和 shell 命令，抽取公共逻辑时要避免引入网页路径耦合问题。
3. 两板间结果若只回传成功/失败，手簿侧诊断能力会弱一些，因此日志路径、日志关键字和联调抓取方式需要同时约定清楚。

## 8. 建议的下一步

建议先补齐以下决策，再进入开发：

1. 明确协议上如何区分“接口板升级”和“算法板网页升级”。
2. 明确升级成功后由 RK3588 自主重启还是由接口板二次下发重启命令。
3. 明确联调阶段用于排障的日志抓取路径和关键字。

如果按上述结论继续落代码，最合理的实施顺序是：

1. 先抽取 RK3588 `fjslam_api` 的网页升级公共函数。
2. 再补 `io_services` 的新板间触发入口。
3. 最后在 SC206E `fjservice/ota` 中接入下载后分流和状态映射。
