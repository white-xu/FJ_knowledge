# 修改说明

## Plan

- plan 文件：[virtual_udisk_firmware_upgrade_requirement.md](/home/linux/code/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/WORKFLOW/PLAN/virtual_udisk_firmware_upgrade_requirement.md)

## 实施内容

- 按 plan 在现有升级主脚本中新增虚拟 U 盘导包入口。
- 保持现有 `ota_upgrade_from_handbook()`、`ota_proc_upgrade_package()`、`ota_decode_file()` 与后续系统/APP/模组升级流程不变。
- 新增基于文件大小稳定窗口的“拷贝完成”判定，避免文件尚未复制完成时误触发升级。
- 新增与现有升级锁 `OTA_UPGRADE_LOCK` 的互斥判断，避免与 4G OTA 或手簿升级并发。
- 在主循环中先执行虚拟 U 盘导包检测，再进入现有手簿升级和 4G OTA 检测。
- 本次增量补充 `sync && echo 3 > /proc/sys/vm/drop_caches` 落盘刷新逻辑，满足更新后的需求约束。
- 本次增量补充导包前剩余空间检查，避免空间不足时继续进入升级准备流程。
- 本次进一步收敛缓存刷新失败路径：`drop_caches` 或 `sync` 失败时，不再继续累积稳定计数，保持等待状态。

## 涉及文件

- [firmwareUpdate.sh](/home/linux/code/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/ota/firmwareUpdate.sh)
  - 新增 `OTA_UDISK_DIR` 与 U 盘导包状态文件配置。
  - 新增 `ota_udisk_reset_state()`，用于清理导包状态。
  - 新增 `ota_udisk_get_file_size()`，用于读取包大小。
  - 新增 `ota_udisk_refresh_cache()`，用于执行 `sync` 和 `drop_caches`。
  - 新增 `ota_udisk_check_space()`，用于导包前剩余空间检查。
  - 新增 `ota_udisk_find_package()`，用于查找单个合法整包。
  - 新增 `ota_udisk_check_complete()`，用于按轮询周期判断文件已稳定。
  - 新增 `ota_udisk_stage_package()`，用于把整包移动到 `OTA_WEB_DIR` 并自动写入 `upgrade_start`。
  - 新增 `ota_upgrade_from_udisk()`，作为虚拟 U 盘导包总入口。
  - 修改 `main()` 主循环，接入 `ota_upgrade_from_udisk()`。
  - 在 `main` 初始化入口创建 `OTA_UDISK_STATE_DIR`。
  - 补充 `ota_udisk_check_complete()` 失败分支控制，刷新缓存失败时直接返回等待，不再误进入完成态。

## 与 Plan 对应关系

- “复用现有手簿升级主流程”：
  - 实际通过 `ota_upgrade_from_udisk() -> ota_upgrade_from_handbook()` 实现，没有新增独立升级框架。
- “自动检测拷贝完成”：
  - 实际通过 `ota_udisk_check_complete()` 的稳定窗口实现。
- “与现有 OTA 升级互斥”：
  - 实际复用 `OTA_UPGRADE_LOCK` 与 `OTA_WEB_DIR/upgrade_start` 状态做前置拦截。
- “不新增来源标识”：
  - 未修改 `fj_api.c`、`fj_ota.c` 等协议或状态上报逻辑。
- “检测到文件存在时刷新到磁盘并回收缓存”：
  - 实际通过 `ota_udisk_refresh_cache()` 接入到 `ota_udisk_check_complete()`。
- “空间不足时不得继续进入升级”：
  - 实际通过 `ota_udisk_check_space()` 在 `ota_udisk_stage_package()` 前拦截。
- “落盘刷新失败时不得误判为复制完成”：
  - 实际通过 `ota_udisk_check_complete()` 中的失败即等待策略实现。

## 复用说明

- 复用了现有 `firmwareUpdate.sh main` 统一轮询框架。
- 复用了现有 `ota_upgrade_from_handbook()` 入口。
- 复用了现有 `ota_proc_upgrade_package()` 整包识别、搬运、解包逻辑。
- 复用了现有 `ota_decode_file()` 以及后续系统、APP、模组升级主流程。
- 复用了现有 `OTA_UPGRADE_LOCK` 互斥机制。
- 继续复用现有大小稳定判定，仅在其基础上补充落盘刷新和空间检查。

## 验证结果

- 已执行：
  - `sh -n etc/ota/firmwareUpdate.sh`
  - 结果：通过，未发现 shell 语法错误。
- 未执行：
  - 板端 USB 虚拟 U 盘导包联调
  - 实际整包复制稳定性验证
  - 与 4G OTA/手簿升级并发互斥联调
- 未执行原因：
  - 当前环境为代码工作区，无法直接模拟设备侧虚拟 U 盘与整包升级运行环境。

## 风险与待确认事项

- 当前实现默认扫描 `/data/mscdisk` 根目录中的 `R2112_receiver_*.bin`，未切换到专用子目录；如果产品要求固定子目录，需要再收敛扫描范围。
- 当前“拷贝完成”阈值为连续 2 个轮询周期大小不变。结合主循环 10 秒周期，实际约为 20 秒，需板端验证是否合适。
- 当前策略在检测到多个合法整包时会拒绝处理并记录日志，符合保守策略，但需产品侧确认是否接受。
- 当前导入使用 `mv`，即整包从 `/data/mscdisk` 被移入 `OTA_WEB_DIR`。如果产品期望保留原文件，需要改为复制并引入去重机制。
- `drop_caches` 为系统级动作，虽然当前已限制在文件发现和文件大小变化时触发，但仍需板端验证其对整机 IO 的副作用。
- 当前空间检查只覆盖导包到 `OTA_WEB_DIR` 前的最低保护，未覆盖后续解包空间预算。
- 当前仍需板端验证：在 `drop_caches` 持续失败场景下，系统是否会长期等待且日志足够可诊断。
