---
name: project-compile
description: 按R2112工程编译说明执行接口板与算法板的编译、打包、产物归档流程。适用于用户要求根据变更内容编译SC206E接口板、编译RK3588算法板、打rootfs应用deb包，或将产物整理到code/output时间戳目录的场景。
---

# Project Compile

当任务是根据 R2112 工程代码变更执行编译、打包并归档输出件时，使用本技能。

## 前提条件

先创建编译输出件保存目录：

`code/output/YYYY-MMDD-HHMM/`

示例：

`code/output/2026-0313-1810/`

## 接口板编译

### 技能1：编译 `etc.tar.gz` 应用软件包

执行步骤：

1. 切换到 `fj` 普通用户。
2. 进入 `code/SC206E/r2112_receiver_2.0`。
3. 执行 `./fj_build.sh`。
4. 选择 `42` 并回车启动编译。
5. 生成文件：`code/SC206E/r2112_receiver_2.0/output/etc.tar.gz`。

### 接口板场景规则

检查提供的 `WORKFLOW/MODIFY/编号-需求描述.md`，如果 `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice` 目录下有文件修改时：

1. 执行接口板编译技能 1，生成 `code/SC206E/r2112_receiver_2.0/output/etc.tar.gz`，如果有编译报错自动修复。
2. 将生成的 `code/SC206E/r2112_receiver_2.0/output/etc.tar.gz` 放到目录：`code/output/YYYY-MMDD-HHMM/SC206E/`。

## 算法板编译

### 技能1：编译 `io_services`

执行步骤：

1. 普通用户下，执行 `sudo -s` 并输入密码 `Fj123456` 切换到 `root` 帐号。
2. 执行 `sudo docker ps -a | grep fj-cross-compiler-1804-codex`，如果没有启动时运行命令：`sudo docker start fj-cross-compiler-1804-codex`，启动 `fj-cross-compiler-1804-codex` docker 环境。
3. 执行 `sudo docker exec -it fj-cross-compiler-1804-codex /bin/bash` 命令，进入 `fj-cross-compiler-1804-codex` docker 环境。
4. 进入 `/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services`。
5. 执行 `[ ! -e 3rdlibarys ] && ln -sf /mnt/sdb1/code/3rdlibarys 3rdlibarys`。
6. 执行 `./do_build.sh`。
7. 选择 `41` 并回车启动编译。
8. 如果编译失败，自动分析解决编译问题后，重新编译。
9. 等待编译完成，生成文件：`/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services/build_aarch64_Release/io_services`。
10. 退出 `fj-cross-compiler-1804-codex` docker 容器。
11. 如果编译成功，拷贝 `io_services` 到目录：`/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/rootfs_data/rk3588/r2112/usr/local/bin`。

### 技能2：打包 rootfs 应用 `.deb` 安装包

执行步骤：

1. 普通用户下，执行 `sudo -s` 并输入密码 `Fj123456` 切换到 `root` 帐号。
2. 进入 `/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/rootfs_data`。
3. 执行 `./pack_script.sh`。
4. 选择 `402` 并回车启动编译。
5. 如果编译失败，自动分析解决编译问题后，重新编译。
6. 等待打包结束，生成文件：`fj-a4-r2112-YYYYMMDDHHMM-版本号-校验码.deb`。
7. 将生成的 `fj-a4-r2112-YYYYMMDDHHMM-版本号-校验码.deb` 放到目录：`code/output/YYYY-MMDD-HHMM/RK3588/`。

### 算法板场景规则

场景一：检查提供的 `WORKFLOW/MODIFY/编号-需求描述.md`，如果 `code/RK3588/io_services` 目录代码有修改时：

1. 执行算法板编译技能 1。
2. 执行算法板编译技能 2。

场景二：检查提供的 `WORKFLOW/MODIFY/编号-需求描述.md`，如果 `code/RK3588/io_services` 目录代码没有修改，但是 `code/RK3588/rootfs_data` 目录有代码修改时：

1. 执行算法板编译技能 2。
