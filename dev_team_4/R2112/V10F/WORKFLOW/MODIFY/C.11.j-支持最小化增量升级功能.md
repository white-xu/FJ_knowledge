# 修改说明

## Plan

- plan 文件：[C.11.j-支持最小化增量升级功能.md](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/WORKFLOW/PLAN/C.11.j-支持最小化增量升级功能.md)

## 实施内容

- 复核现有最小增量 OTA 方案后，保留了 `firmwareUpdate.sh` 中已经存在的最小包升级闭环。
- 在 [fj_build.sh](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/fj_build.sh) 中补齐机型区分入口，使最小包打包和现有全量 OTA 菜单语义保持一致：
  - `90` 对应 V10 最小化 OTA
  - `91` 对应 V100 最小化 OTA
- 保留并复用现有 commit 校验、目标映射、删除清单和最小包封装逻辑，避免新增第二套打包框架。
- 延续 [Makefile_so](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/Makefile_so) 的依赖拆分，使最小包内容和真实重编产物保持一致。

## 实际修改文件

- [fj_build.sh](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/fj_build.sh)
  - 新增 `prepare_fjservice_v10()`，复用 `41` 的 V10 构建路径。
  - 将原先仅支持 V100 的 `pack_min_ota_bin_v100()` 抽象为通用 `pack_min_ota_bin()`。
  - 菜单项改为 `90 -> V10`、`91 -> V100`。
  - 为 V10 和 V100 输出不同的最小包归档名：
    - V10：`ota_package_min_${SYS_VER}.tar.gz`
    - V100：`ota_package_min_${SYS_VER}_v100.tar.gz`
  - 保留并沿用现有最小包目标映射规则，包括 `keyservice` 共享源码的特殊处理。

- [Makefile_so](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/Makefile_so)
  - 保持独立 target + 独立依赖的结构。
  - 各升级工具、`keyservice`、`libfjservice.so`、`vsftpd` 子构建继续按源码变化触发更新。

## 未修改但已复核文件

- [firmwareUpdate.sh](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/ota/firmwareUpdate.sh)
  - 当前已具备最小包识别、覆盖 `/data/etc/`、重建 `/etc/etc.tar.gz` 和统一重启逻辑。
  - 本次未重复修改，避免与现有升级流程产生无关差异。

## 与 Plan 对应关系

- plan 中“`90 -> V10`、`91 -> V100`”的新增约束已落地到 `fj_build.sh`。
- plan 中“复用 `41/42` 现有构建路径”的要求已通过 `prepare_fjservice_v10()` 和 `prepare_fjservice_v100()` 落地。
- plan 中“`Makefile_so` 必改”的目标已由当前独立依赖结构承接。
- plan 中“最小增量包内容需和真实构建产物一致”的要求，已通过最小包目标映射和 `Makefile_so` 依赖治理共同落实。

## 复用说明

- 复用了现有 `validate_base_commit()`、`collect_min_ota_targets()`、`copy_min_targets_to_app_dir()`、`min_update_info` 和 `delete.list` 机制。
- 复用了现有 `41/42` 的 `fjservice` 构建逻辑，没有新增新的编译入口。
- 复用了现有 `firmwareUpdate.sh` 的最小包升级闭环，没有重写设备侧升级流程。

## 验证结果

- 已执行：`bash -n code/SC206E/r2112_receiver_2.0/fj_build.sh`
- 已执行：`rg -n "prepare_fjservice_v10|prepare_fjservice_v100|pack_min_ota_bin\\(|90\\. pack ota-bin minimal|91\\. pack ota-bin minimal|90\\)|91\\)" code/SC206E/r2112_receiver_2.0/fj_build.sh`
- 已执行：`make -n -f Makefile_so all BUILD_TYPE=debug`
- 已执行：`git -C code/SC206E/r2112_receiver_2.0 diff -- fj_build.sh quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/Makefile_so`

- 未执行：真实交叉编译
- 未执行原因：当前回合以代码收口为主，未进入完整构建阶段。

- 未执行：`./fj_build.sh` 菜单 `90/91` 实包生成
- 未执行原因：该流程会触发实际编译，当前仅完成脚本与依赖层验证。

- 未执行：设备 OTA 升级联调
- 未执行原因：未进入升级下发与真机验证阶段。

## 风险与待确认事项

- `fj_build.sh` 当前已支持双入口，但 V10 和 V100 仍共用同一套最小包目标映射规则；若后续两机型的 `etc` 产物差异继续扩大，需要再把映射规则细分到机型维度。
- `Makefile_so` 当前主要覆盖 `.c` 级依赖，头文件变化仍存在漏触发编译的潜在风险。
- `make -n` 过程中仍会出现环境提示 `xhost: unable to open display ":0"`，但返回码为 `0`，未阻断本次 dry-run 验证。
