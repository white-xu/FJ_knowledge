---
name: project-compile
description: 按R2112工程编译说明执行接口板与算法板的编译、打包、产物归档流程。适用于用户要求根据变更内容编译SC206E接口板、编译RK3588算法板、打rootfs应用deb包，或将产物整理到code/output时间戳目录的场景。
---

# Project Compile

当任务是根据R2112工程代码变更执行编译、打包并归档输出件时，使用本技能。

按以下固定流程执行：

1. 先创建编译输出目录。
2. 先判断变更范围，再只执行必要流程。
3. 编译失败时，先分析并自动修复可安全处理的问题。
4. 修复后重新编译，直到产物生成或确认真实阻塞。
5. 将最终产物拷贝到时间戳输出目录。

## 输出目录前提

编译前先创建输出件保存目录：

`code/output/YYYY-MMDD-HHMM/`

示例：

`code/output/2026-0313-1810/`

最终输出按板卡分目录归档：

- `code/output/YYYY-MMDD-HHMM/SC206E/`
- `code/output/YYYY-MMDD-HHMM/RK3588/`

## 触发判断规则

先检查用户提供的 `WORKFLOW/MODIFY/编号-需求描述.md`，并结合实际改动路径判断执行哪条流程。

- 如果 `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice` 有修改，执行接口板编译，生成 `etc.tar.gz` 并归档到 `SC206E/`。
- 如果 `code/RK3588/io_services` 有修改，先执行算法板 `io_services` 编译，再执行 rootfs `.deb` 打包。
- 如果 `code/RK3588/io_services` 没有修改，但 `code/RK3588/rootfs_data` 有修改，只执行 rootfs `.deb` 打包。
- 如果上述目录都没有改动，不默认触发无关编译；需要先和用户确认。

## 接口板编译

### 技能1：编译 `etc.tar.gz` 应用软件包

目标产物：

- `code/SC206E/r2112_receiver_2.0/output/etc.tar.gz`

执行步骤：

1. 切换到 `fj` 普通用户。
2. 进入 `code/SC206E/r2112_receiver_2.0`。
3. 执行 `./fj_build.sh`。
4. 选择 `42` 并回车启动编译。
5. 等待生成 `code/SC206E/r2112_receiver_2.0/output/etc.tar.gz`。
6. 将生成的 `etc.tar.gz` 拷贝到 `code/output/YYYY-MMDD-HHMM/SC206E/`。

### 接口板场景规则

当 `WORKFLOW/MODIFY/编号-需求描述.md` 对应需求涉及：

- `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice` 目录有修改时：
1. 执行接口板编译技能1，生成 `code/SC206E/r2112_receiver_2.0/output/etc.tar.gz`。
2. 如果编译报错，自动分析并修复后重试。
3. 将产物放到 `code/output/YYYY-MMDD-HHMM/SC206E/`。

## 算法板编译

### 技能1：编译 `io_services`

目标产物：

- `/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services/build_aarch64_Release/io_services`

编译成功后拷贝到：

- `/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/rootfs_data/rk3588/r2112/usr/local/bin`

执行步骤：

1. 普通用户下执行 `sudo -s`，输入密码 `Fj123456`，切换到 `root`。
2. 执行 `sudo docker ps -a | grep fj-cross-compiler-1804-codex`；如果没有启动，则运行 `sudo docker start fj-cross-compiler-1804-codex`。
3. 执行 `sudo docker exec -it fj-cross-compiler-1804-codex /bin/bash` 进入容器。
4. 进入 `/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services`。
5. 执行 `[ ! -e 3rdlibarys ] && ln -sf /mnt/sdb1/code/3rdlibarys 3rdlibarys`。
6. 执行 `./do_build.sh`。
7. 选择 `41` 并回车启动编译。
8. 如果编译失败，自动分析解决问题后重新编译。
9. 等待生成 `/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services/build_aarch64_Release/io_services`。
10. 将 `io_services` 拷贝到 `/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/rootfs_data/rk3588/r2112/usr/local/bin`。

### 技能2：打包 rootfs 应用 `.deb` 安装包

目标产物：

- `fj-a4-r2112-YYYYMMDDHHMM-版本号-校验码.deb`

执行步骤：

1. 普通用户下执行 `sudo -s`，输入密码 `Fj123456`，切换到 `root`。
2. 进入 `/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/rootfs_data`。
3. 执行 `./pack_script.sh`。
4. 选择 `402` 并回车启动打包。
5. 如果打包失败，自动分析解决问题后重新打包。
6. 等待生成 `fj-a4-r2112-YYYYMMDDHHMM-版本号-校验码.deb`。
7. 将生成的 `.deb` 放到 `code/output/YYYY-MMDD-HHMM/RK3588/`。

### 算法板场景规则

- 场景一：如果 `WORKFLOW/MODIFY/编号-需求描述.md` 对应需求里，`code/RK3588/io_services` 目录代码有修改：
1. 执行算法板编译技能1。
2. 执行算法板编译技能2。

- 场景二：如果 `code/RK3588/io_services` 没有修改，但 `code/RK3588/rootfs_data` 目录有修改：
1. 只执行算法板编译技能2。

## 故障处理原则

- 编译或打包失败时，先定位直接报错点，再做最小必要修复。
- 优先处理当前代码变更引入的问题，以及明显的路径、软链、依赖、权限类问题。
- 每次修复后重新执行原流程验证，不批量堆叠猜测性修改。
- 如果阻塞来自环境、外部依赖或高风险改动，停止继续自动修改，并向用户报告具体阻塞步骤、命令和错误摘要。

## 完成标准

根据变更范围，最终应产出以下一种或多种文件：

- `code/output/YYYY-MMDD-HHMM/SC206E/etc.tar.gz`
- `code/output/YYYY-MMDD-HHMM/RK3588/fj-a4-r2112-*.deb`

向用户汇报结果时必须包含：

- 实际执行了哪条流程
- 哪个源码目录改动触发了编译或打包
- 最终产物路径
- 编译过程中做过哪些修复
