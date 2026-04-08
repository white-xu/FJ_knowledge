# C.11.j-支持最小化增量升级功能

## 1. 需求理解

### 1.1 刷新后的 PRD 目标

本次需求聚焦 SC206E 接口板 OTA 打包与升级闭环，目标是让 `fj_build.sh` 在现有全量 OTA 之外，支持一种“按历史 commit 计算最小变更集”的最小化增量升级包。刷新后的 PRD 已经把需求边界补得比较完整，核心要求如下：

1. 充分理解 `code/SC206E/r2112_receiver_2.0/fj_build.sh` 中输入 `42` 后的 `fjservice` 打包流程。
2. 充分理解 `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/ota/firmwareUpdate.sh` 的 APP 升级逻辑。
3. 在 `fj_build.sh` 中新增 `90` 命令入口，打最小增量 OTA 包。
4. 打包时要求输入上一次提交的 Git commit hash，并完成合法性校验。
5. 最小 OTA 升级包与普通 OTA 包在文件名上必须有明确区分。
6. 最小包升级时，只把解压出来的增量内容覆盖到运行态 `/data/etc/`。
7. 覆盖完成后，要重新生成 `/etc/etc.tar.gz`，最后重启设备。
8. 检查 `Makefile_so`，确保下列可执行文件只有在对应源文件发生变化时才更新：
   - `etc/keyservice`
   - `etc/ota/firmware/RTK/um980/um980_update`
   - `etc/ota/firmware/RTK/k803/k803_update`
   - `etc/ota/firmware/IMU/fss_download`
   - `etc/ota/firmware/RADIO/hx/hx_download`
   - `etc/ota/firmware/RTK/x5/x5_update`
   - `etc/ota/firmware/LASER/laser_download`
9. 最小化 OTA 打包入口需要和现有机型区分保持一致：
   - `90` 编译 V10 最小化 OTA 包
   - `91` 编译 V100 最小化 OTA 包

### 1.2 本次更新后的分析结论

和上一版分析不同，这次结合代码现状重新核对后可以确认：

1. `fj_build.sh` 中的 `90` 菜单、commit 校验、变更路径收集、最小包命名、`min_update_info/delete.list` 等主流程代码已经存在。
2. `firmwareUpdate.sh` 中已经有最小包识别、覆盖 `/data/etc/`、应用删除清单、重建 `/etc/etc.tar.gz` 的实现框架。
3. 当前 `fj_build.sh` 的最小包入口只有 `90 -> V100`，尚未按新 PRD 拆成 `90 -> V10`、`91 -> V100`。
4. `Makefile_so` 当前是否满足“按源码变化触发单独产物更新”，已经成为最小包内容是否准确的关键前置条件。

因此，这份更新后的 plan 仍按“基于现有实现收口并补齐新约束”展开，但这次 `fj_build.sh` 和 `Makefile_so` 都属于明确必改项。

## 2. 现状分析

### 2.1 `fj_build.sh` 当前最小增量打包能力

文件：`code/SC206E/r2112_receiver_2.0/fj_build.sh`

已确认现状：

1. `90)` 菜单已经存在，会提示输入 `BASE_COMMIT_HASH`。
2. `validate_base_commit()` 已实现：
   - 校验 commit 是否存在；
   - 校验该 commit 是否为 `HEAD` 祖先。
3. `prepare_fjservice_v100` 会先复用 `42` 的构建链路，先产出最新 `fjservice/etc` 内容。
4. `collect_min_ota_targets()` 已基于 `git diff --name-status <base>..HEAD` 收集变更。
5. `collect_min_target_for_path()` 已经建立了“源码路径 -> 最终 OTA 目标文件”的部分映射。
6. `pack_min_ota_bin_v100()` 已具备：
   - 生成 `APP/etc.tar.gz`
   - 生成 `APP/min_update_info`
   - 按需生成 `APP/delete.list`
   - 输出 `R2112_APP_MIN.tar`
   - 生成带 `min_<base>_<head>` 标识的最终 `.bin`
   - 输出 `ota_package_min_${SYS_VER}_v100.tar.gz`
7. 当前未看到对应的 V10 最小包函数与 `91)` 菜单入口，说明现状仍是“单入口、单机型”实现。

这说明“最小增量 OTA 包”主干功能已经进入代码，但机型维度还没有按刷新后的 PRD 完整拆开。

### 2.2 `firmwareUpdate.sh` 当前最小增量升级能力

文件：`code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/ota/firmwareUpdate.sh`

已确认现状：

1. `ota_upgrade_fw APP` 分支在解出 `R2112_APP*.tar` 后，会先调用 `ota_is_min_package()` 判断是否存在 `APP/min_update_info`。
2. 若是最小包，则走 `ota_upgrade_app_min()`：
   - 先确保 `/data/etc` 存在；
   - 将 `APP/etc.tar.gz` 直接解到 `/data/`，等价于覆盖运行态 `/data/etc/`；
   - 执行 `ota_apply_min_delete_list()` 删除需要移除的旧文件；
   - 调用 `ota_rebuild_etc_archive()` 重建 `/etc/etc.tar.gz`；
   - 继续复用现有 `ota_board_upgrade` 处理板卡固件目录；
   - 设置 `OTA_APP_UPGRADE=1`。
3. 设备最终重启不是在 `ota_upgrade_app_min()` 内直接执行，而是沿用现有 OTA 总流程，在 `ota_chk_reboot()` 中统一判断并重启。

这与刷新后的 PRD 目标基本一致，只是“最后重启设备”这件事是通过现有 OTA 统一重启机制完成，而不是局部函数单独重启。

### 2.3 当前主要缺口一：最小包入口仍未区分 V10 / V100

文件：`code/SC206E/r2112_receiver_2.0/fj_build.sh`

当前问题：

1. 现有最小包逻辑只有 `90)`，并且其实现直接走 `prepare_fjservice_v100` 与 `pack_min_ota_bin_v100`。
2. 这和刷新后的 PRD 第 8 条不一致，因为新需求明确要求：
   - `90` 编译 V10 最小化 OTA 包
   - `91` 编译 V100 最小化 OTA 包
3. 由于 V10 与 V100 在普通 OTA 打包中本来就已分为 `88` 和 `89`，最小包入口也应保持同样的机型分层，避免菜单语义不一致。

结论：

- `fj_build.sh` 不仅要保留现有 V100 最小包链路，还需要补一套 V10 对应入口，或将现有逻辑抽象成可复用函数后分别挂到 `90` 和 `91`。

### 2.4 当前主要缺口二：`Makefile_so` 仍会无差别重编

文件：`code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/Makefile_so`

当前 `all: $(TARGET)` 下直接串行执行：

1. 输出 `etc/lib64/libfjservice.so`
2. 输出 `etc/keyservice`
3. 输出 `etc/ota/firmware/RTK/um980/um980_update`
4. 输出 `etc/ota/firmware/RTK/k803/k803_update`
5. 输出 `etc/ota/firmware/IMU/fss_download`
6. 输出 `etc/ota/firmware/RADIO/hx/hx_download`
7. 输出 `etc/ota/firmware/RTK/x5/x5_update`
8. 输出 `etc/ota/firmware/LASER/laser_download`
9. 进入 `tools/vsftpd-3.0.5` 子目录构建

问题在于：

1. 这些产物没有拆成独立 target 与依赖关系。
2. 只要执行一次 `make -f Makefile_so all`，这些可执行文件就会统一重编并覆盖。
3. 这与本次 PRD 第 7 条“只有对应源文件有修改时才更新”不一致。

因此，刷新后的需求分析里，`Makefile_so` 必须从“可选优化”升级为“必改项”。

## 3. 推荐实施方案

### 3.1 总体策略

建议本需求按“已有功能收口 + 构建依赖治理”两条线完成：

1. 保留并复用 `fj_build.sh` / `firmwareUpdate.sh` 中已经写好的最小增量逻辑。
2. 补齐 `Makefile_so` 的依赖拆分，使最小增量包依赖的产物更新时间与源码变更真正对齐。
3. 将最小包打包入口按机型拆分为 V10 / V100 两条路径，但尽量复用共用实现。
4. 仅做最小范围修改，不改变现有 OTA 外层包结构与设备侧主升级流程。

### 3.2 `fj_build.sh` 侧实施要点

文件：`code/SC206E/r2112_receiver_2.0/fj_build.sh`

建议保留当前已存在的最小包主流程，重点做以下确认和收口：

1. 将当前单一 `90` 入口改为机型区分入口：
   - `90` 对应 V10 最小增量 OTA
   - `91` 对应 V100 最小增量 OTA
2. 继续使用 `validate_base_commit()` 校验 commit hash。
3. 将现有最小包公共逻辑抽成可复用函数，分别由 V10 / V100 入口调用。
4. 保持“先执行对应机型的 `fjservice` 构建，再做增量目标收集与拷贝”的流程。
   - V10 入口应复用 `41` 对应的构建逻辑
   - V100 入口应复用 `42` 对应的构建逻辑
5. 继续使用 `min_update_info` 和 `delete.list` 作为设备侧识别与删除依据。
6. 结合 `Makefile_so` 的改造，重新核对 `collect_min_target_for_path()` 的映射是否仍准确：
   - 业务源码变更应映射到 `etc/lib64/libfjservice.so`
   - `tools/key_proc/*` 变更应映射到 `etc/keyservice`
   - 各升级工具目录变更应映射到对应升级工具二进制
7. 文件名规则除了 `min` 标识外，还要与现有 V10 / V100 打包语义保持一致，避免输出包名与菜单入口脱节。

说明：

当前 `fj_build.sh` 的主干逻辑已可复用，但由于新 PRD 新增了机型拆分入口，这次不再只是“链路复验”，而是需要补齐双入口结构。

### 3.3 `firmwareUpdate.sh` 侧实施要点

文件：`code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/ota/firmwareUpdate.sh`

建议以现有实现为基础，仅做必要收口：

1. 保留 `ota_is_min_package()` 的识别逻辑。
2. 保留 `ota_upgrade_app_min()` 的覆盖逻辑，因为它已经满足“把最小包内容覆盖到 `/data/etc/`”。
3. 保留 `ota_rebuild_etc_archive()`，因为它已经满足“更新 `/etc/etc.tar.gz`”。
4. 明确通过现有 `ota_chk_reboot()` 执行最终重启，不需要再额外插入单独重启点。
5. 增加最小包升级日志验证点，确保出现异常时能明确区分：
   - 解包失败
   - 删除清单应用失败
   - `/etc/etc.tar.gz` 重建失败
   - 板卡固件子升级失败

说明：

当前设备侧最小升级主逻辑已经存在，重点是验证其与刷新后的打包结果完全一致，并补充日志与异常场景说明。

### 3.4 `Makefile_so` 侧必须补齐的改造

文件：`code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/Makefile_so`

建议将当前“统一在 `$(TARGET)` 配方中直接编译所有产物”的结构，改造成“每个产物一个独立 target + 明确依赖”的形式。核心目标不是改变编译结果，而是改变“何时重编”的判定方式。

建议拆分为以下目标：

1. `etc/lib64/libfjservice.so`
   - 依赖：`$(APP_SRCS)` 以及头文件变化（可先按现有工程能力做源码级依赖，后续再补自动依赖）。
2. `etc/keyservice`
   - 依赖：`tools/key_proc/key_proc.c`、`common/fj_string_s.c`、`common/lwrb.c`、`log/fj_log.c`
3. `etc/ota/firmware/RTK/um980/um980_update`
   - 依赖：`tools/um980_update/*.c`
4. `etc/ota/firmware/RTK/k803/k803_update`
   - 依赖：`tools/k803_update/*.c`
5. `etc/ota/firmware/IMU/fss_download`
   - 依赖：`tools/fss_update/*.c`
6. `etc/ota/firmware/RADIO/hx/hx_download`
   - 依赖：`tools/hx_update/*.c`
7. `etc/ota/firmware/RTK/x5/x5_update`
   - 依赖：`tools/x5_update/*.c`
8. `etc/ota/firmware/LASER/laser_download`
   - 依赖：`tools/KG2_update/*.c`
9. `tools/vsftpd-3.0.5`
   - 维持子目录构建，但要确认子构建结果同步到 `etc/vsftpd` 与 `etc/vsftpd.conf` 的规则是否也具备按变更更新能力。

建议新的 `all` 目标改为依赖上述产物集合，而不是直接在单一配方里无差别重编。

这样可以满足两件事：

1. 符合刷新后的 PRD 第 7 条约束。
2. 减少无意义的产物刷新，避免对最小增量场景造成误导。

## 4. 涉及修改文件与改动目的

### 4.1 `code/SC206E/r2112_receiver_2.0/fj_build.sh`

改动目的：

1. 将最小增量 OTA 打包入口调整为 `90 -> V10`、`91 -> V100`。
2. 复用 `41/42` 的现有构建路径，避免新增第二套编译流程。
3. 复核 `git diff` 结果与 `etc` 目标文件的映射关系。
4. 与 `Makefile_so` 的目标拆分保持一致，保证增量包中纳入的文件集合准确。

### 4.2 `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/ota/firmwareUpdate.sh`

改动目的：

1. 保持最小增量包识别、覆盖 `/data/etc/`、重建 `/etc/etc.tar.gz` 的闭环。
2. 核对日志与异常处理，确保最小包升级问题可定位。
3. 继续复用现有统一重启流程，避免引入重复重启逻辑。

### 4.3 `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/Makefile_so`

改动目的：

1. 将当前统一重编结构调整为独立目标依赖结构。
2. 使 PRD 指定的各可执行文件仅在对应源码变化时更新。
3. 降低最小增量打包场景中的无关产物刷新。

## 5. 实施步骤建议

### 5.1 第一阶段：收口现有最小增量主流程

1. 将 `fj_build.sh` 的最小包入口调整为 `90` 和 `91` 两个机型菜单。
2. 核对 V10 / V100 入口生成的最小包目录结构和命名结果。
3. 核对 `firmwareUpdate.sh` 中最小包识别条件是否与打包侧输出一致。
4. 核对删除场景是否通过 `delete.list` 正确处理。

### 5.2 第二阶段：改造 `Makefile_so`

1. 拆分独立目标及依赖关系。
2. 保持现有编译参数、输出路径和目录结构不变。
3. 避免顺手重构无关构建逻辑。

### 5.3 第三阶段：做最小闭环验证

1. 分别验证 `90` 和 `91` 的菜单入口是否正确对应 V10 / V100。
2. 修改 `fjservice` 普通业务源码，确认最小包只纳入 `libfjservice.so` 和必要附属文件。
3. 修改 `tools/key_proc`，确认只更新 `etc/keyservice`。
4. 修改某个板卡升级工具源码，确认只更新对应工具二进制。
5. 制造删除场景，确认 `delete.list` 能删除运行态旧文件。
6. 在设备侧验证：
   - 覆盖 `/data/etc/` 成功；
   - `/etc/etc.tar.gz` 已更新；
   - OTA 流程结束后按现有机制重启。

## 6. 风险与后续建议

### 6.1 当前主要风险

1. `Makefile_so` 若只做最小拆分而没有完整头文件依赖，仍可能出现“头文件变了但目标未重编”的漏编译风险。
2. `collect_min_target_for_path()` 目前是手工映射规则，后续如果新增工具目录或新增部署文件，容易漏配。
3. 机型拆分后，若 V10 / V100 的最小包共用函数没有把打包差异参数化干净，可能出现菜单与产物不匹配的问题。
4. 最小包升级依赖当前 `/data/etc/` 为基底，若设备现场目录已被人工修改，最终合并结果可能与预期存在差异。
5. `delete.list` 只处理显式记录的删除路径，若映射规则漏掉删除场景，会残留旧文件。

### 6.2 后续建议

1. 本次先按 PRD 要求完成最小可用落地，不引入新依赖。
2. `fj_build.sh` 中建议将 V10 / V100 最小包入口复用同一套公共打包函数，通过参数区分机型，避免两套逻辑继续分叉。
3. 后续可考虑为 `Makefile_so` 增加自动依赖生成，进一步降低漏编译风险。
4. 后续可考虑把“源码路径 -> OTA 目标路径”的映射抽成独立配置，降低维护成本。
5. 若后面增量升级需求继续扩展，建议补一套固定的“最小包打包 + 设备升级”回归测试用例。
