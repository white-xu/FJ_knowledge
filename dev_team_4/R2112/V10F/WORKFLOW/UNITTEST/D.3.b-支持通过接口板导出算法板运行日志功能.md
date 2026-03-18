# 验收测试用例

## 用例信息

- 对应 plan：[WORKFLOW/PLAN/D.3.b-支持通过接口板导出算法板运行日志功能.md](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/WORKFLOW/PLAN/D.3.b-支持通过接口板导出算法板运行日志功能.md)
- 适用范围：SC206E 接口板 `fjservice/fj_log.sh` 与 RK3588 `io_services` 导日志联动功能
- 前置条件：
  - 设备为 V10F，SC206E 与 RK3588 正常启动
  - `/data/mmc2/rk3588_share` 已挂载到 RK3588 对端共享目录
  - RK3588 侧 `io_services` 进程正常运行，`/usr/local/bin/fj_execute export_log` 可执行
  - 接口板 `fjservice` 正在运行

## 用例 1: 正常导出算法板日志并纳入接口板总包

- 步骤：
  1. 手簿触发一次“导出日志”。
  2. 等待接口板导出结束。
  3. 查看接口板当天目录 `/data/mmc2/log/YYYYMMDD-DAYS/rk3588/`。
  4. 解压 `/data/mmc2/log.tar.gz` 并检查 `rk3588/` 子目录。
- 预期：
  - `rk3588/` 目录存在。
  - 目录内存在一个 `<SN>_<YYYY-MM-DD-HH-MM-SS>.zip` 文件。
  - `rk3588_share` 共享目录中不再保留该 zip 原文件。
  - 最终 `log.tar.gz` 中包含 `rk3588/<SN>_<时间戳>.zip`。

## 用例 2: 算法板导出内容与网页导出同源

- 步骤：
  1. 先通过网页 `http://10.33.68.254:880` 导出一次日志。
  2. 再通过手簿触发接口板导出日志。
  3. 对比两个 zip 的文件名规则、压缩格式、密码以及核心内容目录。
- 预期：
  - 两边导出的文件名规则一致，均为 `<SN>_<YYYY-MM-DD-HH-MM-SS>.zip`。
  - zip 密码均为 `fjdynamics`。
  - 核心内容一致，至少包含 `lidarweb_log.txt`、`logs/`、`calibration/` 等网页导出同源内容。

## 用例 3: 算法板导日志失败时接口板总导出继续

- 步骤：
  1. 临时让 `/usr/local/bin/fj_execute export_log` 返回失败，例如重命名 `/fjslam_lib/ipc/lidarapp_log.txt`。
  2. 手簿触发一次“导出日志”。
  3. 检查接口板当天目录和最终 `log.tar.gz`。
- 预期：
  - 接口板总导出流程不中断，仍能生成 `/data/mmc2/log.tar.gz`。
  - `/data/mmc2/log/YYYYMMDD-DAYS/rk3588/export_error.txt` 存在，并记录失败原因。
  - `rk3588/` 目录中没有残留半成品 zip。

## 用例 4: 共享目录异常时失败可见

- 步骤：
  1. 断开或卸载 `/data/mmc2/rk3588_share`。
  2. 手簿触发一次“导出日志”。
  3. 检查 `rk3588/export_error.txt`。
- 预期：
  - 接口板总导出继续完成。
  - `export_error.txt` 记录 `share dir missing` 或等价错误信息。

## 用例 5: `fjservice` 未运行时失败可见

- 步骤：
  1. 停止接口板 `fjservice`。
  2. 直接执行 `/data/etc/shell/fj_log.sh get 1`。
  3. 检查 `rk3588/export_error.txt`。
- 预期：
  - 脚本整体不崩溃。
  - `export_error.txt` 记录 `fjservice not running` 或等价错误信息。

## 用例 6: 串口返回空文件名时失败可见

- 步骤：
  1. 在 RK3588 侧临时修改 `fj_execute export_log` 使其退出码为 0 但不输出路径，或在 `io_services` 中模拟空返回。
  2. 触发接口板导日志。
  3. 检查当天 `rk3588/` 目录。
- 预期：
  - 接口板记录 `export_error.txt`。
  - 不会在 `rk3588/` 中生成空文件名文件。
  - 最终总包流程继续。

## 用例 7: 多次连续导出

- 步骤：
  1. 连续触发 3 次手簿日志导出，每次间隔不少于 10 秒。
  2. 检查每次导出后的 `rk3588/` 目录与总包内容。
- 预期：
  - 每次都能得到对应时间戳的 zip 或明确失败文件。
  - 不会因上一次的 `/tmp/rk3588_log_export_path`、`/tmp/rk3588_log_export_result` 残留导致本次误判成功。

## 用例 8: 天数参数不影响算法板导出语义

- 步骤：
  1. 分别执行 `/data/etc/shell/fj_log.sh get 1` 与 `/data/etc/shell/fj_log.sh get all`。
  2. 对比两次导出的 `rk3588/` 产物。
- 预期：
  - 算法板导出的 zip 均只表示一次按网页逻辑生成的完整日志包。
  - 不存在根据 `1/all` 切换而改变算法板内部采集范围的行为。

## 建议采集日志

- 接口板：
  - `ps | grep fjservice`
  - `cat /data/mmc2/log/YYYYMMDD-DAYS/rk3588/export_error.txt`
  - `ls -l /data/mmc2/log/YYYYMMDD-DAYS/rk3588`
- 算法板：
  - `/usr/local/bin/fj_execute export_log`
  - `ls -l /var/www/html/fjslam_data/rk3588_share`
  - `ls -l /var/www/html/fjslam_data/rk3588_share/temp_log`
  - `grep -n "LIDAR_CMD_GET_LOG\\|HandleGetLogFile\\|export_log" io_services/fj_execute 运行日志`
