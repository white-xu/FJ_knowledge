# 修改说明

## Plan

- plan 文件：[D.5.f-支持手簿升级算法板linux驱动功能.md](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/WORKFLOW/PLAN/D.5.f-支持手簿升级算法板linux驱动功能.md)

## 实施内容

- 按新 Plan 收口接口板 `img` 升级判断逻辑，不再查询 RK3588 当前保留的 `img` 文件名，改为由接口板直接扫描共享目录 `/data/mmc2/rk3588_share`。
- 保留现有 `deb` 升级链路不变。
- 增加 `deb` 升级成功后的共享目录收尾：删除 `/data/mmc2/rk3588_share` 中全部 `.deb` 应用升级包。
- 保留 RK3588 新增的 `img` 升级执行命令，只删除“查询当前 img 文件名”和“备份最新 img 供查询”的旧设计残留。
- 补强接口板本地固件目录 `opendir()` 失败时的 `errno/strerror(errno)` 日志，便于定位开机时序问题。

## 实际修改文件

- [fj_lidar.h](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.h)
- [fj_lidar.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.c)
- [communication_module.hpp](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services/src/communication/communication_module.hpp)
- [communication_module.cpp](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services/src/communication/communication_module.cpp)

## 逐项说明

### 1. 接口板 `fj_lidar.h`

- 删除旧的 `LIDAR_CMD_GET_IMG_NAME(0x0108)` 命令定义。
- 保留 `LIDAR_CMD_INFORM_IMG_UPGRADE(0x0109)` 作为唯一新增的 `img` 升级命令。

### 2. 接口板 `fj_lidar.c`

- 删除 `LIDAR_get_rk3588_img_name()` 和 `0x0108` 的接收处理分支。
- 新增共享目录 `.img` 文件识别函数，只匹配 `a4-v10-r2112-*.img`。
- 新增共享目录扫描函数：
  - 统计共享目录命中的 `.img` 数量
  - 在仅有 1 个时返回该文件名
- 新增共享目录清理函数：
  - 当共享目录存在 1 个但与本地不一致，或存在 2 个及以上时，删除共享目录中所有命中的 `.img`
- 新增共享目录 `.deb` 清理函数：
  - 在 `deb` 升级 ACK 成功后，删除共享目录中全部 `.deb`
- 更新 `LIDAR_rk3588_linux_upgrade()`：
  - 本地查找唯一 `.img`
  - 扫描共享目录当前状态
  - 同名时直接跳过
  - 不同名或多文件时先清理再拷贝
  - 最后通知 RK3588 执行 `img` 升级
- 更新 `LIDAR_rk3588_deb_upgrade()`：
  - `deb` 升级命令返回成功后，清空共享目录遗留 `.deb`
- 更新 `LIDAR_get_local_firmware_file()`：
  - `opendir("/data/etc/ota/firmware/RK3588")` 失败时打印 `errno` 和 `strerror(errno)`

### 3. 算法板 `communication_module.hpp`

- 删除旧的 `LIDAR_CMD_GET_IMG_NAME(0x0108)` 命令定义。
- 删除 `HandleGetImgName()` 声明。
- 保留 `LIDAR_CMD_INFORM_IMG_UPGRADE(0x0109)` 和 `HandleInformImgUpgrade()`。

### 4. 算法板 `communication_module.cpp`

- 删除 `RK3588_UPGRADE_BACKUP_DIR` 相关逻辑。
- 删除以下旧设计残留：
  - `EnsureDirExists()`
  - `FindSingleBackupFile()`
  - `CleanupBackupFilesBySuffix()`
  - `BackupLatestFirmware()`
  - `HandleGetImgName()`
- 删除 `msgProc()` 中的 `0x0108` 分支。
- 保留 `HandleInformImgUpgrade()`：
  - 共享目录文件存在检查
  - 文件名 MD5 提取
  - `md5sum` 校验
  - 复制到 `/userdata/update.img`
  - 执行 `update ota /userdata/update.img`
- 去掉 `deb/img` 升级成功后“备份最新包到算法板本地”的行为，使实现与新 Plan 一致。

## 复用说明

- 继续复用接口板现有 `deb` 升级主干：
  - `LIDAR_get_local_firmware_file()`
  - `LIDAR_copy_rk3588_firmware()`
  - `LIDAR_inform_rk3588_upgrade()`
  - `LIDAR_inform_rk3588_reboot()`
- 继续复用接口板现有共享目录扫描/删除模式，在同一文件内扩展出 `.deb` 清理逻辑。
- 继续复用 RK3588 现有升级执行模式：
  - 共享目录取包
  - 文件名 MD5 提取
  - `md5sum` 校验
  - 串口 ACK/NACK 返回
- 未新增第三方依赖。

## 验证结果

- 已执行：`git diff --check -- code/SC206E/.../fj_lidar.h code/SC206E/.../fj_lidar.c code/RK3588/io_services/src/communication/communication_module.hpp code/RK3588/io_services/src/communication/communication_module.cpp`
- 结果：通过
- 已执行：检索目标文件中是否还残留 `GET_IMG_NAME/0x0108/HandleGetImgName/BackupLatestFirmware`
- 结果：无残留
- 未执行：完整交叉编译
- 原因：当前回合以逻辑收口为主，未重新进入完整 SC206E/RK3588 构建链路

## 风险与待确认事项

- 开机升级流程是否仍存在 `/data/etc/ota/firmware/RK3588` 挂载或目录时序问题，需要设备侧复测确认。
- 当前共享目录 `.img` 识别规则按 `a4-v10-r2112-*.img` 实现；如果后续文件名前缀变化，需要同步调整匹配规则。
- 当前共享目录 `.deb` 清理按“全部 `.deb` 文件”实现；若后续共享目录引入其他非 RK3588 用途的 `.deb`，需要再细化匹配规则。
- 本次只按新 Plan 移除了“查询 RK3588 当前 img 文件名”的旧路径；如果现场还有其他模块依赖 `0x0108`，需要再做全链路回归确认。
