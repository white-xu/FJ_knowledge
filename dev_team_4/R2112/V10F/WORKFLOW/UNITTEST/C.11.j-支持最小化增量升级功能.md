# 验收测试用例

## 对应 Plan

- plan 文件：[C.11.j-支持最小化增量升级功能.md](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/WORKFLOW/PLAN/C.11.j-支持最小化增量升级功能.md)

## 测试目标

- 验证最小包打包入口已按机型拆分为 `90 -> V10`、`91 -> V100`。
- 验证 `fj_build.sh` 的最小包目标映射与 `Makefile_so` 的依赖规则一致。
- 验证最小增量 OTA 打包与现有设备升级链路兼容，不回归全量 OTA 逻辑。

## 用例 1：菜单入口机型区分验证

- 前置条件：进入 `code/SC206E/r2112_receiver_2.0`
- 步骤：
  - 执行 `./fj_build.sh`
  - 观察菜单项
- 预期结果：
  - 菜单中存在 `90. pack ota-bin minimal (V10)`
  - 菜单中存在 `91. pack ota-bin minimal (V100)`

## 用例 2：V10 最小包入口验证

- 前置条件：准备一组基线 commit 与当前代码差异，且差异只涉及接口板 `fjservice` 相关内容
- 步骤：
  - 执行 `./fj_build.sh`
  - 选择 `90`
  - 输入合法基线 commit hash
  - 等待打包完成
- 预期结果：
  - 先复用 V10 的 `fjservice` 构建流程
  - 生成最小包归档 `ota_package_min_${SYS_VER}.tar.gz`
  - 不生成 `_v100` 后缀归档

## 用例 3：V100 最小包入口验证

- 前置条件：准备一组基线 commit 与当前代码差异，且差异只涉及接口板 `fjservice` 相关内容
- 步骤：
  - 执行 `./fj_build.sh`
  - 选择 `91`
  - 输入合法基线 commit hash
  - 等待打包完成
- 预期结果：
  - 先复用 V100 的 `fjservice` 构建流程
  - 生成最小包归档 `ota_package_min_${SYS_VER}_v100.tar.gz`

## 用例 4：普通业务源码变更只触发 `libfjservice.so`

- 前置条件：仅修改 `ota/fj_ota.c`、`fj_api.c` 或 `common/fj_comm.c` 这类普通业务源码
- 步骤：
  - 执行 `make -n -f Makefile_so all BUILD_TYPE=debug`
  - 执行 `./fj_build.sh`，分别测试 `90` 和 `91`
  - 输入修改前的基线 commit hash
  - 解压最小包
- 预期结果：
  - `etc/lib64/libfjservice.so` 会参与更新
  - `keyservice` 不应被无关夹带
  - 最小包中仅包含必要业务产物

## 用例 5：`keyservice` 专属源码变更只触发 `keyservice`

- 前置条件：仅修改 `tools/key_proc/key_proc.c`
- 步骤：
  - 执行 `make -n -f Makefile_so etc/keyservice BUILD_TYPE=debug`
  - 执行 `./fj_build.sh`，分别测试 `90` 和 `91`
  - 输入修改前的基线 commit hash
  - 解压最小包
- 预期结果：
  - `etc/keyservice` 会被重新构建
  - 最小包中包含 `etc/keyservice`
  - 不应额外夹带无关工具产物

## 用例 6：共享依赖源码变更同时触发 `libfjservice.so` 和 `keyservice`

- 前置条件：仅修改以下任一文件：
  - `common/fj_string_s.c`
  - `common/lwrb.c`
  - `log/fj_log.c`
- 步骤：
  - 执行 `make -n -f Makefile_so etc/keyservice BUILD_TYPE=debug`
  - 执行 `./fj_build.sh`，分别测试 `90` 和 `91`
  - 输入修改前的基线 commit hash
  - 解压最小包
- 预期结果：
  - `etc/keyservice` 会参与更新
  - `etc/lib64/libfjservice.so` 也会参与更新
  - 最小包中同时包含上述两个产物

## 用例 7：板卡升级工具源码变更只触发对应工具二进制

- 前置条件：分别单独修改以下目录之一：
  - `tools/um980_update/`
  - `tools/k803_update/`
  - `tools/fss_update/`
  - `tools/hx_update/`
  - `tools/x5_update/`
  - `tools/KG2_update/`
- 步骤：
  - 执行 `make -n -f Makefile_so all BUILD_TYPE=debug`
  - 执行 `./fj_build.sh`，分别测试 `90` 和 `91`
  - 输入修改前的基线 commit hash
  - 解压最小包
- 预期结果：
  - 仅对应工具二进制触发更新
  - 最小包只包含对应的 `etc/ota/firmware/...` 文件

## 用例 8：非法 commit hash 拒绝打包

- 前置条件：进入 `code/SC206E/r2112_receiver_2.0`
- 步骤：
  - 执行 `./fj_build.sh`
  - 选择 `90` 或 `91`
  - 输入一个不存在的 commit hash
- 预期结果：
  - 脚本提示 `invalid commit hash`
  - 不生成新的最小包

## 用例 9：非祖先 commit hash 拒绝打包

- 前置条件：准备一个不属于当前 `HEAD` 祖先链的 commit hash
- 步骤：
  - 执行 `./fj_build.sh`
  - 选择 `90` 或 `91`
  - 输入该 commit hash
- 预期结果：
  - 脚本提示 `is not an ancestor of HEAD`
  - 不生成新的最小包

## 用例 10：无差异时不生成最小包

- 前置条件：输入当前 `HEAD` commit hash
- 步骤：
  - 执行 `./fj_build.sh`
  - 选择 `90` 或 `91`
  - 输入当前 `HEAD` hash
- 预期结果：
  - 脚本提示 `no changed files found`
  - 不生成新的最小包

## 用例 11：设备侧最小包升级闭环验证

- 前置条件：
  - 使用菜单 `90` 或 `91` 生成一个合法最小包
  - 设备当前软件基线与该最小包基线一致
- 步骤：
  - 通过手簿或本地 OTA 方式下发最小包
  - 观察设备侧 `ota.log`
  - 升级后检查 `/data/etc/` 和 `/etc/etc.tar.gz`
- 预期结果：
  - 设备能识别最小包分支
  - 增量文件已覆盖到 `/data/etc/`
  - `/etc/etc.tar.gz` 已按最新运行态重建
  - OTA 流程结束后设备按原有机制重启

## 用例 12：全量 OTA 回归验证

- 前置条件：准备一份原有正常全量 OTA 包
- 步骤：
  - 按现有流程执行一次 V10 全量 OTA
  - 按现有流程执行一次 V100 全量 OTA
- 预期结果：
  - 仍分别走原有全量 OTA 逻辑
  - 不受本次最小包双入口调整影响

## 备注

- 本次测试重点是“双入口正确性”“构建依赖准确性”和“最小包内容准确性”。
- 若现场发现 V10 和 V100 的最小包内容存在机型差异问题，应优先回查 `fj_build.sh` 的共用最小包映射规则是否需要进一步按机型细分。
