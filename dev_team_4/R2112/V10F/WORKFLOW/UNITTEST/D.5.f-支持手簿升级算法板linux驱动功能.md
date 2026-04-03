# 验收测试用例

## 对应用例

- plan 文件：[D.5.f-支持手簿升级算法板linux驱动功能.md](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/WORKFLOW/PLAN/D.5.f-支持手簿升级算法板linux驱动功能.md)
- modify 文件：[D.5.f-支持手簿升级算法板linux驱动功能.md](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/WORKFLOW/MODIFY/D.5.f-支持手簿升级算法板linux驱动功能.md)

## 用例 1：共享目录没有 img 时执行升级

### 前置条件

- `/data/etc/ota/firmware/RK3588` 下存在唯一 `.deb`
- `/data/etc/ota/firmware/RK3588` 下存在唯一 `a4-v10-r2112-*.img`
- `/data/mmc2/rk3588_share` 下没有 `a4-v10-r2112-*.img`

### 步骤

1. 触发接口板开机 OTA 升级流程。
2. 观察接口板 `fj_service.log`。
3. 观察算法板 `/tmp/io_services.INFO` 和 `/tmp/io_services.ERROR`。

### 预期结果

- 接口板日志显示共享目录命中数为 `0`
- 若 `deb` 分支发生升级，`deb` ACK 成功后共享目录中的 `.deb` 被全部删除
- 接口板将本地 `.img` 拷贝到共享目录
- 接口板向 RK3588 发送 `0x0109`
- 算法板日志出现 `.img` 文件存在检查、MD5 校验、复制到 `/userdata/update.img`、执行 `update ota /userdata/update.img`
- deb/img 流程结束后，接口板统一发送重启命令

## 用例 2：共享目录已有同名 img 时跳过 img 升级

### 前置条件

- `/data/etc/ota/firmware/RK3588` 下存在唯一 `a4-v10-r2112-*.img`
- `/data/mmc2/rk3588_share` 下存在 1 个同名 `a4-v10-r2112-*.img`

### 步骤

1. 触发接口板开机 OTA 升级流程。
2. 观察接口板 `fj_service.log`。

### 预期结果

- 接口板日志显示共享目录命中数为 `1`
- 接口板日志打印“share img already match”或等效语义
- 不执行共享目录清理
- 不再重复拷贝 `.img`
- 不发送 `0x0109`

## 用例 3：共享目录已有 1 个不同名 img 时先清理再升级

### 前置条件

- `/data/etc/ota/firmware/RK3588` 下存在唯一本地 `a4-v10-r2112-*.img`
- `/data/mmc2/rk3588_share` 下存在 1 个不同名 `a4-v10-r2112-*.img`

### 步骤

1. 触发接口板开机 OTA 升级流程。
2. 观察接口板 `fj_service.log`。
3. 检查共享目录最终文件。

### 预期结果

- 接口板先删除共享目录旧 `.img`
- 删除成功后再把本地 `.img` 拷贝到共享目录
- 最终共享目录只保留本地同名 `.img`
- 接口板发送 `0x0109`

## 用例 4：共享目录有多个 img 时全部清理后升级

### 前置条件

- `/data/mmc2/rk3588_share` 下存在 2 个及以上 `a4-v10-r2112-*.img`
- 本地固件目录存在唯一 `a4-v10-r2112-*.img`

### 步骤

1. 触发接口板开机 OTA 升级流程。
2. 观察接口板 `fj_service.log`。
3. 检查共享目录最终文件数量。

### 预期结果

- 接口板删除共享目录中全部命中的 `.img`
- 删除完成后重新拷贝本地 `.img`
- 最终共享目录仅剩 1 个新 `.img`
- 接口板发送 `0x0109`

## 用例 5：算法板 img 文件不存在时返回失败

### 前置条件

- 接口板已发送 `0x0109`
- 发送前人为删除算法板共享目录对应 `.img`

### 步骤

1. 触发 `img` 升级。
2. 观察算法板 `/tmp/io_services.ERROR`。
3. 观察接口板 `fj_service.log` ACK 结果。

### 预期结果

- 算法板日志提示共享目录 `.img` 不存在
- RK3588 返回失败 ACK
- 接口板记录 `img upgrade failed`
- 不进入统一重启

## 用例 6：算法板 img MD5 校验失败时返回失败

### 前置条件

- 共享目录 `.img` 文件名中的 MD5 与文件实际 MD5 不一致

### 步骤

1. 触发 `img` 升级。
2. 观察算法板 `/tmp/io_services.INFO`、`/tmp/io_services.ERROR`。
3. 观察接口板 `fj_service.log`。

### 预期结果

- 算法板打印期望 MD5 与实际 MD5
- 日志出现 `MD5 checksum mismatch`
- RK3588 返回失败 ACK
- 接口板记录 `img upgrade failed`

## 用例 7：本地固件目录打不开时日志包含 errno

### 前置条件

- 人为让 `/data/etc/ota/firmware/RK3588` 在升级触发时不可访问，或在早期开机阶段复现该场景

### 步骤

1. 触发接口板开机 OTA 升级流程。
2. 观察接口板 `fj_service.log`。

### 预期结果

- 原错误日志从单纯的 `Cannot open directory /data/etc/ota/firmware/RK3588` 变成包含 `errno` 和 `strerror(errno)` 的完整信息
- 可据此判断是 `ENOENT`、权限问题还是挂载时序问题

## 用例 8：deb 和 img 都跳过时不重启

### 前置条件

- 本地 `.deb` 文件名包含 RK3588 当前应用版本号
- 共享目录存在 1 个与本地同名的 `a4-v10-r2112-*.img`

### 步骤

1. 触发接口板开机 OTA 升级流程。
2. 观察接口板 `fj_service.log`。

### 预期结果

- deb 分支判断为跳过
- img 分支判断为跳过
- 日志打印“rk3588 firmware already up to date”或等效语义
- 不发送统一重启命令

## 用例 9：deb 升级成功后共享目录中的 deb 被全部清理

### 前置条件

- `/data/etc/ota/firmware/RK3588` 下存在 1 个需要升级的 `.deb`
- `/data/mmc2/rk3588_share` 下存在 1 个或多个 `.deb`

### 步骤

1. 触发接口板开机 OTA 升级流程。
2. 观察接口板 `fj_service.log`。
3. 在 `deb` 升级成功后检查 `/data/mmc2/rk3588_share`。

### 预期结果

- 接口板完成 `.deb` 拷贝和 `0x0104` 通知
- `deb` ACK 成功后，日志打印共享目录 `.deb` 删除成功
- `/data/mmc2/rk3588_share` 中不再残留任何 `.deb`
- 不影响后续 `.img` 分支执行
