# 验收测试用例

## 关联 Plan

- plan 文件：[virtual_udisk_firmware_upgrade_requirement.md](/home/linux/code/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/WORKFLOW/PLAN/virtual_udisk_firmware_upgrade_requirement.md)

## 测试目标

- 验证虚拟 U 盘整包导入可自动接入现有手簿升级主流程。
- 验证文件未复制完成时不会误触发升级。
- 验证与 4G OTA、现有手簿升级任务互斥。
- 验证异常场景下系统不会误升级，并保留明确日志。

## 前置条件

- 设备已烧录包含本次修改的 `firmwareUpdate.sh`。
- `fjservice` 正常启动，`ota_daemon_entry()` 已拉起 `firmwareUpdate.sh main`。
- 设备侧虚拟 U 盘路径映射到 `/data/mscdisk`。
- 测试包准备：
  - 合法整包：`R2112_receiver_V10.2.6.8_code_1250_11111.bin`
  - 非法命名包：`test.bin`
- 可访问设备日志，重点关注 `ota.log` 和 `firmwareUpdate.sh` 相关输出。

## 用例 1：合法整包自动触发升级

- 步骤：
  1. 将合法整包复制到 `/data/mscdisk`
  2. 等待不少于 30 秒
  3. 观察日志中是否先出现 `ota_udisk_refresh_cache`
  4. 观察 `/data/fj_upgrade/web_upgrade/upgrade_start` 是否被自动创建
  5. 观察日志中是否出现 `ota_udisk_stage_package` 成功日志
  6. 观察后续是否进入 `ota_upgrade_from_handbook`
- 预期结果：
  - 首次发现文件或文件大小变化后应执行 `sync/drop_caches`
  - 文件在稳定窗口后被导入 `OTA_WEB_DIR`
  - 自动触发现有手簿升级主流程
  - 后续解包和升级流程开始执行

## 用例 2：复制未完成时不得误升级

- 步骤：
  1. 使用大包或限速复制方式向 `/data/mscdisk` 写入合法整包
  2. 在文件仍持续增长阶段观察系统 20 秒以上
  3. 检查是否已产生 `upgrade_start`
- 预期结果：
  - 文件大小变化期间不得触发导入
  - 不得进入 `ota_upgrade_from_handbook`
  - 日志应显示 `package still copying`

## 用例 3：落盘刷新失败

- 步骤：
  1. 在可控测试环境中模拟 `echo 3 > /proc/sys/vm/drop_caches` 失败
  2. 向 `/data/mscdisk` 复制合法整包
  3. 观察日志与导包行为
- 预期结果：
  - 日志包含 `ota_udisk_refresh_cache` 失败信息
  - 系统不会因为刷新失败而直接判定文件已完整
  - 刷新失败当轮不得继续累积稳定计数
  - 仅在后续刷新成功后，才允许重新进入稳定窗口判定

## 用例 4：非法文件名不得触发升级

- 步骤：
  1. 将 `test.bin` 复制到 `/data/mscdisk`
  2. 等待至少 30 秒
- 预期结果：
  - 不得触发导入
  - 不得生成 `upgrade_start`
  - 不得进入现有升级主流程

## 用例 5：多个合法整包并存

- 步骤：
  1. 同时向 `/data/mscdisk` 放入两个不同的 `R2112_receiver_*.bin`
  2. 等待至少 30 秒
- 预期结果：
  - 系统拒绝处理
  - 不生成 `upgrade_start`
  - 日志包含 `multiple packages found`

## 用例 6：与 4G OTA 互斥

- 步骤：
  1. 先触发 4G OTA，使 `OTA_UPGRADE_LOCK` 存在
  2. 再向 `/data/mscdisk` 复制合法整包
  3. 等待至少 30 秒
- 预期结果：
  - 虚拟 U 盘导包不得触发升级
  - 日志包含 `upgrade locked`
  - 当前 4G OTA 任务不受影响

## 用例 7：与手簿升级互斥

- 步骤：
  1. 在 `OTA_WEB_DIR` 中放入手簿升级包并创建 `upgrade_start`
  2. 同时向 `/data/mscdisk` 复制合法整包
  3. 等待至少 30 秒
- 预期结果：
  - U 盘导包不得覆盖当前手簿升级任务
  - 日志包含 `handbook upgrade pending` 或 `OTA_WEB_DIR busy`

## 用例 8：重复同包处理

- 步骤：
  1. 成功触发一次 U 盘整包升级
  2. 在升级处理完成前后观察 `/data/mscdisk` 与 `OTA_WEB_DIR`
- 预期结果：
  - 包被移动到内部升级目录，不在 `/data/mscdisk` 重复触发
  - 不发生同一包在每个轮询周期重复导入

## 用例 9：空间不足保护

- 步骤：
  1. 将 `OTA_WEB_DIR` 所在分区可用空间压缩到小于测试整包大小
  2. 向 `/data/mscdisk` 复制合法整包
  3. 等待稳定窗口结束
- 预期结果：
  - 导包前被空间检查拦截
  - 日志包含 `ota_udisk_check_space` 或 `no enough space`
  - 不生成 `upgrade_start`
  - 不进入现有升级主流程

## 用例 10：断电恢复

- 步骤：
  1. 在导包完成但升级未结束时断电
  2. 重新上电启动
  3. 观察升级脚本行为与锁文件恢复
- 预期结果：
  - 不出现脚本异常退出导致的持续死锁
  - 现有异常恢复逻辑保持可用
  - 不因为 U 盘残留文件导致无控制重复升级

## 重点检查日志

- `ota_udisk_check_complete`
- `ota_udisk_refresh_cache`
- `ota_udisk_check_space`
- `wait for cache refresh success`
- `cache refresh not ready, keep waiting`
- `ota_udisk_stage_package`
- `ota_upgrade_from_handbook`
- `ota_proc_upgrade_package`

## 未覆盖说明

- 本文件为设备环境验收用例，不替代真实烧录、版本回读与模组升级成功判定。
- RTK、IMU、电台、激光实际升级成功与否，仍需结合对应模块版本回读和板级日志确认。
