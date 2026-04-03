---
name: 3-project-compile
description: 按R2112工程编译说明执行接口板与算法板的编译、打包、产物归档流程。适用于用户要求根据变更内容编译SC206E接口板、编译RK3588算法板、打rootfs应用deb包，或将产物整理到code/output时间戳目录的场景。
---

# R2112 工程编译技能

当任务是根据 R2112 工程代码变更执行编译、打包并归档输出件时，使用本技能。

## 编译说明

### 1. 前提条件

先创建编译输出件保存目录：

`code/output/年-月日-时分/`

示例：

`code/output/2026-0313-1810/`

## 2. 接口板编译

### 接口板编译技能 1：编译 `etc.tar.gz` 应用软件包

1. 切换到 `fj` 普通用户。
2. 进入目录：`code/SC206E/r2112_receiver_2.0`
3. 执行：`./fj_build.sh`
4. 选择 `41`，输入回车启动编译。
5. 生成文件：`code/SC206E/r2112_receiver_2.0/output/etc.tar.gz`

### 接口板场景一

检查提供的 `WORKFLOW/MODIFY/编号-需求描述.md`，如果以下目录下有文件修改：

`code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice`

则执行：

1. 执行接口板编译技能 1，生成 `code/SC206E/r2112_receiver_2.0/output/etc.tar.gz`，如果有编译报错则自动修复。
2. 将生成的 `code/SC206E/r2112_receiver_2.0/output/etc.tar.gz` 放到目录：`code/output/年-月日-时分/SC206E/`
3. 检查提供的 `WORKFLOW/MODIFY/需求编号-需求说明.md` 文件，如果下面的文件有修改，执行相应的拷贝动作。
   限制：
   只允许拷贝本节白名单里明确列出的文件。
   即使本次实际修改涉及其他文件，也不要额外拷贝到 `code/output/年-月日-时分/SC206E/etc/`。
   特别是：不要拷贝 `fjservice` 文件；`fjservice` 不属于本技能允许自动归档的调试软件包范围。
4. 进入目录：`code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc`
   如果 `btservice`、`camservice`、`ch9434.ko`、`fj_ker.ko`、`keyservice`、`uiservice` 有修改，将修改的文件拷贝到目录：`code/output/年-月日-时分/SC206E/etc`

涉及文件：

```text
btservice
camservice
ch9434.ko
fj_ker.ko
keyservice
uiservice
```

5. 进入目录：`code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/init.d`
   如果 `init_qti`、`S30BoardInit`、`S31ttyInit`、`S32UsbFsFormat`、`S33AutoTest` 有修改，将修改的文件拷贝到目录：`code/output/年-月日-时分/SC206E/etc/init.d`

涉及文件：

```text
init_qti
S30BoardInit
S31ttyInit
S32UsbFsFormat
S33AutoTest
```

6. 进入目录：`code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/lib64`
   如果 `libbluetooth.so`、`libfjservice.so`、`libql_bluetooth.so`、`libql_bt.so` 有修改，将修改的文件拷贝到目录：`code/output/年-月日-时分/SC206E/etc/lib64`

涉及文件：

```text
libbluetooth.so
libfjservice.so
libql_bluetooth.so
libql_bt.so
```

7. 进入目录：`code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/shell`
   如果 `fj_daemon`、`fj_dbg.sh`、`fj_execute`、`fj_iot.sh`、`fj_log.sh` 有修改，将修改的文件拷贝到目录：`code/output/年-月日-时分/SC206E/etc/shell`

涉及文件：

```text
fj_daemon
fj_dbg.sh
fj_execute
fj_iot.sh
fj_log.sh
```

8. 进入目录：`code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/ota`
   如果 `firmwareUpdate.sh` 文件有修改，将修改的文件拷贝到目录：`code/output/年-月日-时分/SC206E/etc/ota`

涉及文件：

```text
firmwareUpdate.sh
```

## 3. 算法板编译

### 算法板编译技能 1：编译 `io_services`

1. 普通用户下，执行 `sudo -s` 并输入密码 `Fj123456` 切换到 `root` 帐号。
2. 执行 `sudo docker ps -a | grep fj-cross-compiler-1804-codex`。如果没有启动，则运行 `sudo docker start fj-cross-compiler-1804-codex` 启动容器。
3. 执行 `sudo docker exec -it fj-cross-compiler-1804-codex /bin/bash` 进入 `fj-cross-compiler-1804-codex` docker 环境。
4. 进入目录：`/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services`
5. 执行：`[ ! -e 3rdlibarys ] && ln -sf /mnt/sdb1/code/3rdlibarys 3rdlibarys`
6. 执行：`./do_build.sh`
7. 选择 `41`，输入回车启动编译。
8. 如果编译失败，自动分析解决编译问题后重新编译。
9. 等待编译完成，生成文件：`/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services/build_aarch64_Release/io_services`
10. 退出 `fj-cross-compiler-1804-codex` docker 容器。
11. 如果编译成功，拷贝 `io_services` 到目录：`/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/rootfs_data/rk3588/r2112/usr/local/bin`

### 算法板编译技能 2：打包 rootfs 应用 `deb` 安装包

1. 普通用户下，执行 `sudo -s` 并输入密码 `Fj123456` 切换到 `root` 帐号。
2. 进入目录：`/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/rootfs_data`
3. 执行：`./pack_script.sh`
4. 选择 `402`，输入回车启动编译。
5. 如果编译失败，自动分析解决编译问题后重新编译。
6. 等待打包结束，生成文件：`fj-a4-r2112-年月日时分-版本号-校验码.deb`
7. 将生成的 `fj-a4-r2112-年月日时分-版本号-校验码.deb` 放到目录：`code/output/年-月日-时分/RK3588/`

### 算法板编译技能 3：编译 `lidar-code`

1. 检查 `WORKFLOW/MODIFY/需求编号-需求说明.md` 文件，如果本次修改不涉及 `code/RK3588/lidar-code` 工程修改，退出本流程。
2. 如果提示词中给出了 `lidar-code` 编译服务器 IP 地址，使用提示词给定的 IP；否则使用默认 IP：`172.16.3.183`
3. 检查 `lidar-code` 编译服务器是否可以 ping 通，例如：`ping 172.16.3.183`。如果 ping 不通，本次 `lidar-code` 编译结束。
4. 检查 `WORKFLOW/MODIFY/需求编号-需求说明.md` 文件中描述的 `lidar-code` 代码修改文件，将本地工程 `code/RK3588/lidar-code` 涉及的源码修改拷贝到编译服务器。
   拷贝命令：`scp -i /home/fj/code/R2112_V10F/rk3588_id_rsa.release -P 1922 源文件 root@编译服务器IP:目的文件`
   拷贝示例：`scp -i /home/fj/code/R2112_V10F/rk3588_id_rsa.release -P 1922 code/RK3588/lidar-code/src/fjslam_api/src/alg_part.cpp root@172.16.3.183:/home/loe.li/R2112_V10F/RK3588/lidar-code/src/fjslam_api/src/alg_part.cpp`
5. 登录编译服务器：`ssh -i /home/fj/code/R2112_V10F/rk3588_id_rsa.release -P 1922 root@编译服务器IP`
   登录示例：`ssh -i /home/fj/code/R2112_V10F/rk3588_id_rsa.release -P 1922 root@172.16.3.183`
6. 执行如下命令进入编译目录：`cd /home/loe.li/R2112_V10F/RK3588/lidar-code`
7. 执行：`./fj_build.sh`
8. 选择 `41`，输入回车启动编译。
9. 如果编译失败，自动分析解决编译问题后重新编译。
10. 等待编译完成，生成文件：`./install/lib/fjslam_api/fjslam_api_node`
11. 将生成的 `fjslam_api_node` 拷贝到目录：`code/output/年-月日-时分/RK3588/`
    拷贝命令：`scp -i /home/fj/code/R2112_V10F/rk3588_id_rsa.release -P 1922 root@编译服务器IP:源文件 code/output/年-月日-时分/RK3588/`
    拷贝示例：`scp -i /home/fj/code/R2112_V10F/rk3588_id_rsa.release -P 1922 root@172.16.3.183:/home/loe.li/R2112_V10F/RK3588/lidar-code/install/lib/fjslam_api/fjslam_api_node code/output/年-月日-时分/RK3588/`

### 算法板场景一

检查提供的 `WORKFLOW/MODIFY/编号-需求描述.md`，如果 `code/RK3588/io_services` 目录代码有修改：

1. 执行算法板编译技能 1。
2. 执行算法板编译技能 2。
3. 执行算法板编译技能 3。

### 算法板场景二

检查提供的 `WORKFLOW/MODIFY/编号-需求描述.md`，如果 `code/RK3588/io_services` 目录代码没有修改，但是 `code/RK3588/rootfs_data` 目录有代码修改：

1. 执行算法板编译技能 2。
2. 执行算法板编译技能 3。
