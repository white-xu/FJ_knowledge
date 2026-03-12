
# V10F RTK SLAM软件方案设计文档


# 项目背景


## 产品定位



将三维激光、视觉多源感知、RTK进行深度算法融合，打破传统测量边界，解决从开阔到室内、丛林等信号遮蔽或微弱区域的连续、高精度测量难题。将测绘作业从“单点定位”升级为“全域感知”，为智慧城市、数字孪生提供厘米级、可溯源的空间数据底座。


## 核心价值



全域高精度定位：采用“RTK为筋骨，SLAM为脉络”的融合解算模式。在室外，以精度优于3厘米的RTK定位结果作为全局基准；当进入无卫星信号区域，系统无缝切换至SLAM模式，利用激光雷达和惯性导航持续定位，并通过RTK信息实时校准SLAM位姿，抑制误差累积，确保在室内外复杂场景下均能实现5厘米的绝对测量精度。

智能高效作业：测量效率的变革性提升 “先拍照，后选点”的模式颠覆了顺序作业流程。测量员无需在每个点位都进行扶杆、瞄准、等待稳定的过程，可以像日常拍照一样快速采集现场影像。之后，在办公室或安全区域，即可从一张照片上批量选取多个需要测量的点，由系统通过激光点云自动计算出坐标。这种将外业数据采集与内业点位选择分离的方式，大幅减少了野外停留时间，尤其适用于需要密集取点的区域。

精度可靠性的突破：传统方式中，操作员手部抖动或扶杆不正是测量误差的重要来源之一。Vi-LiDAR功能彻底消除了这一人为干扰因素。由于坐标是基于高精度点云通过照片选点位置反算的，选点过程的手部抖动不会影响最终结果的精度，从而保证了数据质量的稳定可靠。

三维建模：通过智能硬件、智能算法和应用流程深度整合，将高精度的三维建模能力从专业的后处理室同步到作业现场，转换为一种高效的现场感知和决策工具，为测绘行业在效率、安全和应用范围上带来革命性提升。

统一坐标框架：系统建立了统一的坐标框架（如CGCS2000），实现了从室外到室内坐标系的无缝衔接与高度一致。用户无需布设控制点即可进行坐标转换，保障了数据在整个项目范围内的统一性和可用性。


## 专业术语



| 编号 | 缩写 | 说明 | 备注 |
|---|---|---|---|
| 1 | SLAM | 激光雷达采集到的物体信息呈现出一系列分散的、具有准确角度和距离信息的点，被称为点云。通常，激光SLAM系统通过对不同时刻两片点云的匹配与比对，计算激光雷达相对运动的距离和姿态的改变，也就完成了对机器人自身的定位。 | https://zhuanlan.zhihu.com/p/713713166 |
| 2 | sFix |  |  |
| 3 | ROS | Robot Operating System | [该类型的内容暂不支持下载] |



# 硬件总体设计


## 关键风险



| 编号 | 风险项 | 风险消减措施 | 备注 |
|---|---|---|---|
| 1 | 时间同步机制 1）RK3588如何保持与板卡/IMU/照片系统时间戳保持一致； 2）前视摄像头如何打时间戳保持与板卡时间同步； |  |  |
| 2 | RK3588与SC206E usb通信机制 1）数据通信延迟是否影响RK3588算法功能； 2）usb速度能否满足激光点云数据量带宽要求； |  |  |
| 3 | 前视摄像头放在rk3588上时的预览延迟问题 |  |  |



## 方案框图


### 1）软件整理（不用关注）


### 2）硬件整理（此图为准）



会议讨论录屏

https://fjdynamics.feishu.cn/minutes/obcnvxc6ze8o928l33jd9bbi


# 核心功能梳理



| 产品 | 功能域 | 功能描述 | 备注 |
|---|---|---|---|
| 华测ViLi i100 RTK X30 | 测量精度 | 完全遮挡下20m内保持5cm稳定精度，无需切换光学仪器 |  |
|  | 三维扫描 | 扫描获取海量点云，测地通软件一键圈选范围线，自动过滤干扰，“一扫一圈一点” 现场出方量，准确率达 99.98%。非接触测量无需攀爬堆体，安全区域即可完成扫描，实现精度效率安全三重保障。 |  |
|  | 非接触测量 | 现场拍照后在照片上选点，通过激光点云实时算出三维坐标；先拍后选，无需扶杆，告别传统激光RTK手抖测不准问题，一次拍照可测多点，效率大幅提升。搭配 800 万像素长焦高清摄像头，远距拍照放大仍清晰，15 米内稳定保持 5cm 测量精度 | https://www.zhihu.com/zvideo/1747992288259940353 |
|  | 测量/放样 |  |  |
| V10 Fusion | RTK |  |  |
|  | 精度无衰减传递 | 利用激光雷达结合RTK定位数据，反算出遮挡、无信号区域的点坐标，实现持续定位 |  |
|  | 三位建模 | 通过激光雷达和着色镜头完成作业扫描和三维建模，既可以通过app实时三维建模，也可以保存本地后续pc端三维建模 |  |
|  | 非接触式测量 | 改变了传统测量中需要扶杆对准激光点的操作方式。测量员只需对目标区域拍照，然后在照片上选点，设备即可通过激光点云+RTK自动计算出坐标。这不仅避免了因手抖导致的测量误差，还实现了“一照多点”，大幅提升了效率 |  |



## 软件需求规格


# 软件总体架构


## 整体软件架构



Todo


## 雷达点云处理



[ARCHITECTURE_ANALYSIS.md]

嵌入式软件框架同步：

https://fjdynamics.feishu.cn/minutes/obcnz6m33s21w1xxce692mw3?from_source=permission_change


# 代码仓管理


## 1.0版本（当前使用）



| 分类 | 简介 | 说明 | 代码仓 | 责任人 | 分支 |
|---|---|---|---|---|---|
| 嵌入式平台 | linux SDK | 整包img固件 | http://git.fjdynamics.com/fjst_linux/rockchips/rk3588/linux5.10-release-v1.4.0-20231220 | 方剑 | r2112_v10f_dev |
|  | 应用包 | deb升级包 | http://git.fjdynamics.com/fjst_linux/rootfs_data 基于p2_nightly_1.0分支创建r2112_v10f_dev | 方剑 | r2112_v10f_dev |
|  | pps_service | 时间同步 |  |  |  |
|  | io_services | 应用代码 | http://git.fjdynamics.com/fjst_linux/io_services | 沈桢 | r2112_v10f_dev |
|  |  | 三方依赖库 | http://git.fjdynamics.com/fjst_linux/3rdlibarys | 沈桢 | r2112_v10f_dev |
| 嵌入式应用 | 摄像头取流 | 应用层取流 | http://git.fjdynamics.com/rk3588_camera/s2_video_capture     前视摄像头取流 | 王荣 | r2112_v10f_dev |
|  |  | 提供取流api库 | http://git.fjdynamics.com/rk3588_camera/s2_video_client    ROS数据分发 | 王荣 | master |
|  |  | 取流ROS发布 | https://new-gerrit.fjdynamics.com/admin/repos/lidar-software,general | 王荣 | origin/scan_submodule/s2_cam_lib |
|  |  | P2项目不使用 不用关注 | https://new-gerrit.fjdynamics.com/admin/repos/lidar-software,general git clone "ssh://loe.li@10.64.250.199:29418/lidar-software" && (cd "lidar-software" && mkdir -p git rev-parse --git-dir/hooks/ && curl -Lo git rev-parse --git-dir/hooks/commit-msg http://10.64.250.199:8081/tools/hooks/commit-msg && chmod +x git rev-parse --git-dir/hooks/commit-msg) |  |  |
| 应用软件 | P2项目 |  | https://new-gerrit188.fjdynamics.com/admin/repos/lidar-code,general git clone "http://10.64.250.188:8081/lidar-code" && (cd "lidar-code" && mkdir -p git rev-parse --git-dir/hooks/ && curl -Lo git rev-parse --git-dir/hooks/commit-msg http://10.64.250.188:8081/tools/hooks/commit-msg && chmod +x git rev-parse --git-dir/hooks/commit-msg) git checkout -b version/v10f/v1.0 origin/version/v10f/v1.0 |  | origin/version/p2/v1.0 |
|  | V10F项目 | 基于p2/v1.创建 |  |  | origin/version/v100f/v1.0 |
| 算法软件 | P2项目 |  | https://new-gerrit.fjdynamics.com/admin/repos/lidar-slam,general git clone "ssh://loe.li@10.64.250.199:29418/lidar-slam" && (cd "lidar-slam" && mkdir -p git rev-parse --git-dir/hooks/ && curl -Lo git rev-parse --git-dir/hooks/commit-msg http://10.64.250.199:8081/tools/hooks/commit-msg && chmod +x git rev-parse --git-dir/hooks/commit-msg) |  | otter_scan |
|  | V10F项目 | 基于otter_scan创建 2026.03.06 14：15 | git checkout -b r2112_v10f_dev origin/r2112_v10f_dev |  | r2112_v10f_dev |



## 1.1版本（暂时不用）



| 分类 | 简介 | 说明 | 代码仓 | 责任人 | 分支 |
|---|---|---|---|---|---|
| 嵌入式平台 | linux SDK | 整包img固件 | http://git.fjdynamics.com/fjst_linux/rockchips/rk3588/linux5.10-release-v1.4.0-20231220 | 方剑 | master |
|  | 应用包 | deb升级包 | http://git.fjdynamics.com/fjst_linux/rootfs_data 基于p2_nightly_1.0分支创建r2112_v10f_dev，已废弃不用 基于p2_nightly_1.1分支创建r2112_v10f_v1.1 git checkout -b r2112_v10f_v1.1 | 方剑 | r2112_v10f_dev |
|  | pps_service | 时间同步 |  |  |  |
|  | io_services | 应用代码 | http://git.fjdynamics.com/fjst_linux/io_services | 沈桢 | r2112_v10f_dev |
|  |  | 三方依赖库 | http://git.fjdynamics.com/fjst_linux/3rdlibarys | 沈桢 | r2112_v10f_dev |
| 嵌入式应用 | 摄像头取流 | 应用层取流 | http://git.fjdynamics.com/rk3588_camera/s2_video_capture 前视摄像头取流 | 王荣 | master |
|  |  | 提供取流api库 | http://git.fjdynamics.com/rk3588_camera/s2_video_client ROS数据分发 | 王荣 | master |
|  |  | 取流ROS发布 | https://gerrit.fjdynamics.com/admin/repos/lidar-software,general | 王荣 | origin/scan_submodule/s2_cam_lib |
|  |  | P2项目不使用 不用关注 | https://gerrit.fjdynamics.com/admin/repos/lidar-software,general git clone "ssh://loe.li@192.168.32.133:29418/lidar-software" && scp -p -P 29418 loe.li@192.168.32.133:hooks/commit-msg "lidar-software/.git/hooks/" |  |  |
| 应用软件 | P2项目 |  | git clone "ssh://loe.li@192.168.32.133:29418/lidar-code" && scp -p -P 29418 loe.li@192.168.32.133:hooks/commit-msg "lidar-code/.git/hooks/" git checkout -b version/v100f/v1.1 origin/version/v100f/v1.1 |  | origin/version/p2/v1.1 |
|  | V100F项目 | 基于p2/v1.1创建 2026.1.9 11:10 |  |  | origin/version/v100f/v1.1 |
| 算法软件 |  |  | https://gerrit.fjdynamics.com/admin/repos/lidar-slam,general git clone "ssh://loe.li@192.168.32.133:29418/lidar-slam" && scp -p -P 29418 loe.li@192.168.32.133:hooks/commit-msg "lidar-slam/.git/hooks/" |  | otter_scan |


lidar-code子仓库



| Bashfj@fj-OptiPlex-3090:/mnt/sdb1/code/lidar-code/lidar-code$ cat .gitmodules [submodule "src/otter"]        path = src/otter        url = ssh://192.168.32.133:29418/lidar-slam        branch = otter_scan[submodule "src/lidar_cam_joint_calibration"]        path = src/lidar_cam_joint_calibration        url = ssh://192.168.32.133:29418/lidar-slam        branch = lidar_cam_joint_calibration[submodule "src/insta_x3_fj_driver"]        path = src/insta_x3_fj_driver        url = ssh://192.168.32.133:29418/lidar-software        branch = scan_submodule/insta_x3_fj_driver[submodule "src/fjslam_rtk"]        path = src/fjslam_rtk        url = ssh://192.168.32.133:29418/lidar-software        branch = scan_submodule/fjslam_rtk[submodule "src/s2_cam_lib"]        path = src/s2_cam_lib        url = ssh://192.168.32.133:29418/lidar-software        branch = scan_submodule/s2_cam_lib[submodule "baud_rate_adaptive"]        path = baud_rate_adaptive        url = ssh://192.168.32.133:29418/lidar-software        branch = scan_submodule/baud_rate_adaptive[submodule "src/fjslam_stream"]        path = src/fjslam_stream        url = ssh://192.168.32.133:29418/lidar-software        branch = scan_submodule/fjslam_stream[submodule "fisheye_calibration"]        path = fisheye_calibration        url = ssh://192.168.32.133:29418/lidar-software        branch = scan_submodule/fisheye_calibration[submodule "src/fjslam_msgs"]        path = src/fjslam_msgs        url = ssh://192.168.32.133:29418/lidar-software        branch = scan_submodule/p2/fjslam_msgs[submodule "pps_service"]        path = pps_service        url = ssh://192.168.32.133:29418/lidar-software        branch = scan_submodule/pps_service |
|---|


Linux SDK

firmware_config.json



| JSON{      "rk3588": {    "cpu_alias": "a4",    "v10": {      "r2308": {        "version": "1.0.1",        "defconfig": "fj_a4_r2308_v10_defconfig",        "rootfs_imgtype": "ubuntu_2004_ros_noetic",        "features": {          "npu": 0,          "isp": 0        }      }    },...} |
|---|


内核编译

rocksdk/device/rockchip/common/scripts/build.sh

设备树

rocksdk/kernel/arch/arm64/boot/dts/rockchip/fj-a4-r2308-v10.dts



| Plain Text    fan0: pwm-fan {        compatible = "pwm-fan";        #cooling-cells = <2>;        pwms = <&pwm2 0 50000 0>;        cooling-levels = <0 50 100 150 200 255>;    };    fan1: pwm-fan1 {        compatible = "pwm-fan";        #cooling-cells = <2>;        pwms = <&pwm4 0 50000 0>;        cooling-levels = <0 50 100 150 200 255>;    };        # 时间同步功能    pwm_pps: pwm-pps {        compatible = "pps-gpio";        pinctrl-names = "default";        pinctrl-0 = <&pwm8m2_pins>;        gpios = <&gpio3 RK_PD0 GPIO_ACTIVE_HIGH>; //imu    };    rtk_pps: rtk-pps {        compatible = "pps-gpio";        pinctrl-names = "default";        pinctrl-0 = <&pwm10m2_pins>;        gpios = <&gpio3 RK_PD3 GPIO_ACTIVE_HIGH>;    };    &i2c0 {    status = "okay";    pinctrl-0 = <&i2c0m2_xfer>;};&i2c1 {    status = "okay";    pinctrl-0 = <&i2c1m2_xfer>;};&rtk_pps{    status = "okay";};&pwm_pps{    status = "okay";}; |
|---|


rocksdk/kernel/arch/arm64/boot/dts/rockchip/rk3588.dtsi

rocksdk/kernel/arch/arm64/boot/dts/rockchip/rk3588s.dtsi

rocksdk/kernel/arch/arm64/boot/dts/rockchip/rk3588s-pinctrl.dtsi

固件打包工程

目录结构说明



| 路径 |  |  |  |  |  |  |  | 说明 | 责任人 |
|---|---|---|---|---|---|---|---|---|---|
| version |  |  |  |  |  |  |  | 配置信息 |  |
| base-files | etc | systemd | system | fj_cosupload.service |  |  |  |  | 默认禁用 |
|  |  |  |  | fj_discovery.service | fj_discovery -p 29527 |  |  | 设备发现服务 |  |
|  |  |  |  | fj_hostapd.service |  |  |  | WiFi AP 服务 |  |
|  |  |  |  | fj_hwmonitor.service |  |  |  |  |  |
|  |  |  |  | fj_networks.service |  |  |  | 网络管理服务 |  |
|  |  |  |  | fj_remotectrl.service |  |  |  | 远程控制/访问 |  |
|  |  |  |  | fj_sysinit.service |  |  |  | 系统初始化服务 |  |
|  |  |  |  | fj_uvcstreamer.service |  |  |  |  | 默认禁用 |
|  |  |  |  | fj_watchdog.service |  |  |  | 看门狗服务 | 默认禁用 |
|  |  |  |  | fj_webserver.service |  |  |  | Web服务 |  |
|  |  | mosquitto |  |  |  |  |  | mqtt配置 |  |
|  | usr | local | sbin | sysinit.sh |  |  |  | 系统初始化 (USB挂起策略) |  |
| rk3588 | r2308 | etc | iqfiles | camera_mode | cam577-4k.json |  |  | imx577摄像头效果 |  |
|  |  |  |  |  | s2_camera-4k.xml |  |  |  |  |
|  |  |  |  | imx577_VFIM2033-*.json |  |  |  | 相机参数 |  |
|  |  |  |  | sc132gs_VFSC2089-*.json |  |  |  |  |  |
|  |  |  |  | s2_camera.xml |  |  |  |  |  |
|  |  |  | nginx | sites-available |  |  |  | 后台处理 |  |
|  |  |  | cfg | appmanager.json |  |  |  | 应用管理器配置 |  |
|  |  |  | udev | rules.d | fj_rtk.rules |  |  | udev规则 |  |
|  |  |  | rc.local |  |  |  |  | 启动脚本 |  |
|  |  |  | dnsmasq.d | ap.conf |  |  |  | dns配置 |  |
|  |  |  | systemd | system | fj_appmanager.service |  |  | 应用管理 |  |
|  |  |  | rc.local |  |  |  |  | IMU PWM配置 |  |
|  |  | usr | local | bin | s2_camera_check |  |  |  |  |
|  |  |  |  |  | calibration.py |  |  | 内置相机检查功能 |  |
|  |  |  |  |  | baud_rate_adaptive |  |  | baud程序 |  |
|  |  |  |  |  | io_services |  |  | 风扇处理 | 沈帧 |
|  |  |  |  |  | s2_isp_server |  |  | 3A server |  |
|  |  |  |  |  | s2_video_capture |  |  | 摄像头取流 | 王荣 |
|  |  |  |  |  | rtk_finder.sh |  |  |  |  |
|  |  |  |  |  | pps_service |  |  | pps时间同步 |  |
|  |  |  |  |  | fjstream nettools |  |  | 工具集合 |  |
|  |  |  |  | sbin | vehicle_ota.sh |  |  | OTA应用升级 |  |
|  |  |  | share | web | miniweb | pages | calibration.html | 内置相机标定框 |  |
|  |  | fjslam_lib | fjslam_alg | lib | insta_x3_fj_driver | record_tool |  |  | 陈孝顺 |
|  |  |  |  |  |  | insta_x3_fj_driver |  | insta驱动 |  |
|  |  |  |  | _setup_util.py |  |  |  |  |  |
|  |  |  |  | lib | s2_cam_srv | s2_cam_srv |  | 1 命令行工具，用于启动/停止视频录制 2 节点健康检查与自动重启 |  |
|  |  |  |  | share | lidar_cam_calib_script | config | run_lidar_cam_calib.sh |  |  |
|  |  |  |  |  |  |  | cam_calib_data_gen.sh |  |  |
|  |  |  |  |  | livox_ros_drivers2 | config | MID360_config.json | 激光雷达配置文件 |  |
|  |  | var | www | html | fjslam_web |  |  | 前端网页 | 陈孝顺 |
|  |  |  |  |  | post_logger.php |  |  | http日志 |  |
|  |  | root | sdk | CameraSDK-x |  |  |  | Insta X5 SDK |  |
|  |  | mnt | 1A.csv |  |  |  |  | 电池曲线参数 |  |
|  | common | etc | systemd | system | serial-getty@ttyFIQ0.service |  |  |  |  |
|  |  | usr | local | bin | fj_appmanager fj_discovery fj_hostapd V10F不需要 fj_networks fj_remotectrl fj_webserver |  |  |  |  |
|  |  |  |  | sbin | leds.sh |  |  | 灯控制脚本 |  |
|  |  |  |  |  | automount.sh |  |  | 自动挂载脚本 |  |


| 服务 | 代码仓 | 日志 | 备注 |
|---|---|---|---|
| io_services | http://git.fjdynamics.com/fjst_linux/io_services |  |  |
| fj_appmanager | http://git.fjdynamics.com/fjst_linux/fj_services | /mnt/fj_appmanager.log | /etc/cfg/appmanager.json |
| fj_discovery |  |  | V10F不使用 |
| fj_networks |  |  |  |
| fj_webserver |  |  |  |
| fj_hwmonitor |  |  |  |


MCU单片机

Todo


# 固件整包编译


## 1）算法板固件构建


### a）OTA升级包



http://git.fjdynamics.com/fjst_linux/rootfs_data p2_nightly_1.0

sudo ./pack_script.sh -o rk3588 -p r2308

[OTA包构建说明.md]

打包命令：dpkg-deb -Zxz -z9 -b .userapp fj-a4-r2308-{时间戳}-v1.0.3.deb

dpkg -c xxx.deb，获取deb包里面包含的文件如下：

[OTA包里面包含的文件明细.txt]

[fj-a4-r2308-xxx.tar.gz]


### b）线刷大包



1）更新rootfs_data工程

cd linux5.10-release-v1.4.0-20231220/ubuntu_rootfs/rootfs_data

git pull

git branch

git checkout r2112_v10f_dev // 前面的步骤查询出来非此分支时需要执行

git pull

2）修改预制deb包

http://git.fjdynamics.com/fjst_linux/rockchips/rk3588/linux5.10-release-v1.4.0-20231220   master

OTA deb升级包预置到系统固件大包中

firmware_config.json

./fj_build.sh   ---》可以在普通账号下编译

20

编译报错：

添加git访问key修复：



| Plain Textssh-keygen -o -t rsa -b 4096 -C "loe.li@fjdynamics.com"cat /home/lilin/.ssh/id_rsa.pub拷贝key到gitlab网页//配置git账号git config --global user.email "loe.li@fjdynamics.com"git config --global user.name "loe.li" |
|---|



## 2）接口板固件构建



扫描仪项目：http://git.fjdynamics.com/fjd-trion-p1/scan_pack

V100F项目：http://git.fjdynamics.com/embedded/scan_pack

打包日志文件


# 算法板关键流程


## 总体软件架构


## s2_isp_server



Todo


## s2_video_capture



编译：



| Plain Textcd s2_vedeo_capturemkdir buildcd buildcmake ..make |
|---|



## Calibration



Todo


## rtk_finder



Todo


## insta_download



Todo


## io_services



代码仓路径：http://git.fjdynamics.com/fjst_linux/io_services   r2112_v10f_dev分支

http://git.fjdynamics.com/fjst_linux/3rdlibarys      r2112_v10f_dev分支

进程启动方式：由fj_appmanager启动

主要实现功能：

1）智能风扇控制；2）外部存储管理；3）硬件版本检测；4）电源管理；5）WiFi-MCU同步；6）主机状态上报；

软件主要逻辑：

[R2308产品功能分析.md]

代码编译说明：

1）git clone -b r2112_v10f_dev ssh://git@git.fjdynamics.com:19022/fjst_linux/3rdlibarys.git /mnt/sdb1/code/3rdlibarys（权限找方剑）

2）安装docker（注意：安装通用交叉编译环境）

3）进入docker

步骤1）第一次安装docker环境后需要通过此步骤安装ROS环境（已执行过跳过此步）

注意：重复运行下面的脚本命令，会导致ROS环境被误删，导致下次重启docker又要重装，请慎重使用！



| Bashsudo docker ps# 先停止容器# sudo docker stop fj-cross-compiler-1804# sudo docker rm fj-cross-compiler-1804# 加载特定目录sudo docker run -it --name fj-cross-compiler-1804 -v /home/fj/code:/home/fj/code -v /mnt/sdb1/code:/mnt/sdb1/code docker.hub.fjdynamics.com/cross_compiler/18.04:v1 /bin/bash# 进入docker后，安装ROS环境bash io_services/install_ros_melodic.sh |
|---|


步骤2）启动带ROS环境的docker镜像



| Plain Text# step1 查看docker环境是否存在sudo docker ps -a | grep fj-cross-compiler-1804# step2 前提是前面step1能查询到docker环境，再执行下面的命令启动docker环境sudo docker start fj-cross-compiler-1804# step3 运行docker环境sudo docker exec -it fj-cross-compiler-1804 /bin/bash |
|---|


4）docker环境配置



| Bashln -sf /mnt/sdb1/code/3rdlibarys 3rdlibarysssh-keygen -o -t rsa -b 4096 -C ""cat /root/.ssh/id_rsa.pub拷贝key到gitlab网页git config --global user.email "@fjdynamics.com"git config --global user.name "loe.li" |
|---|


5）在docker环境中编译



| Plain Textcd /home/fj/code/R2112_V10F/io_services./do_build.sh  选41编译结束后生成文件如下：./build_aarch64_Release/io_services./build_aarch64_Debug/io_services |
|---|


6）编译完成后通过工具将文件拷贝到设备



| Plain Textmv /root/io_services /usr/local/bin/io_serviceschmod 777 /usr/local/bin/io_serviceskill -9 `pidof io_services` |
|---|


7）运行日志


## pps_service



进程启动方式：由fj_appmanager启动

详见时间同步方案-》扫描仪时间同步方案-》软件流程

应用日志文件：

/fjslam_lib/ipc/lidarapp_log.txt

内核日志开关：

echo 'file pps.c +p' | sudo tee /sys/kernel/debug/dynamic_debug/control

echo 'file kapi.c +p' | sudo tee /sys/kernel/debug/dynamic_debug/control


## fj_appmanager



代码仓路径：http://git.fjdynamics.com/fjst_linux/fj_services/tree/master/fj_appmanager

开机启动服务：rootfs_data/rk3588/r2308/etc/systemd/system/fj_appmanager.service

进程启动方式：/usr/local/bin/fj_appmanager -b -c /etc/cfg/appmanager.json

配置文件路径：http://git.fjdynamics.com/fjst_linux/rootfs_data/blob/p2_nightly_1.0/rk3588/r2308/etc/cfg/appmanager.json    p2_nightly_1.0分支

配置文件启动的文件如下：



| 编号 | 启动命令 | 功能说明 |
|---|---|---|
| 1 | /usr/local/bin/s2_isp_server |  |
| 2 | /usr/local/bin/io_services | 系统管理 |
| 3 | /usr/local/bin/pps_service | 时间同步服务 |
| 4 | /usr/local/bin/s2_video_capture | 摄像头拍照应用程序 |
| 5 | /usr/local/bin/calibration.py |  |
| 6 | /usr/local/bin/rtk_finder.sh |  |
| 7 | /usr/local/bin/insta_download.py |  |


主要实现功能：按照appmanager.json文件配置，启动对应的应用程序，并对进程做监控管理，多次异常时重启系统，日志保存到文件：/mnt/fj_appmanager.log

软件主要逻辑：

[fj_appmanager_analysis.md]



| Markdown`fj_appmanager` 是一个应用进程管理器，主要功能包括：1. **配置管理**：从 JSON 配置文件加载应用列表2. **进程管理**：自动启动、监控、重启应用进程(应用为/etc/cfg/appmanager.json配置文件所指定)3. **条件控制**：支持启动条件、重启间隔、自动重启阈值4. **后台运行**：支持后台守护进程模式5. **信号处理**：正确处理各种系统信号6. **状态监控**：定期更新应用状态信息7. **时间同步**：支持系统时间同步（非Android平台）**核心设计思想：**- 通过主循环定期检查所有应用状态- 自动处理进程异常和重启- 支持灵活的配置和条件控制- 提供完善的日志记录和状态监控 |
|---|



## fj_discovery



代码仓路径：http://git.fjdynamics.com/fjst_linux/fj_services/tree/master/fj_discovery

开机启动服务：rootfs_data/base-files/etc/systemd/system/fj_discovery.service

进程启动方式：/usr/local/bin/fj_discovery -p 29527

主要实现功能：

[fj_discovery_analysis.md]



| Plain Textfj_discovery 是一个设备发现服务，主要功能：UDP 广播：定期在局域网广播设备信息消息接收：接收并解析其他设备的广播消息邻居管理：维护邻居设备列表，自动清理超时设备系统信息收集：收集网络、硬件、固件等信息MQTT 发布：将系统信息发布到 MQTT文件输出：将信息写入临时文件和日志核心设计：使用 UDP 广播实现局域网设备发现通过序列号区分设备，忽略自身消息定期广播与接收并行处理自动清理超时邻居（150 秒）多接口广播，排除 USB 4G 接口工作流程：初始化 UDP 套接字和 MQTT 客户端进入主循环：接收消息 → 到达间隔时广播 → 更新邻居列表定期导出邻居信息到文件接收终止信号时清理资源并退出该服务用于局域网内设备自动发现与信息交换。 |
|---|


提供给如下工具软件使用：（V10F不需要使用，可以删除）



|  |  |
|---|---|



## fj_hwmonitor



代码仓路径：http://git.fjdynamics.com/fjst_linux/fj_services/tree/master/fj_hwmonitor

开机启动服务：rootfs_data/base-files/etc/systemd/system/fj_hwmonitor.service

进程启动方式：/usr/local/bin/fj_hwmonitor $HWMON_OPTS

主要实现功能：



| Plain Textfj_hwmonitor 是一个硬件监控服务，主要功能：输入设备监控：监控 Linux input 设备，检测按键事件（短按/长按）网络接口监控：监控并维护网络接口状态，自动修复桥接配置GPIO 看门狗：周期性喂狗，防止硬件看门狗复位串口看门狗：通过串口与 MCU 通信，发送心跳和系统状态核心设计：面向对象设计，基类 + 多态每个监控模块在独立线程中运行使用原子变量控制线程退出支持多种硬件监控类型集成 MQTT 进行状态发布工作流程：解析命令行参数，确定要监控的设备为每个设备创建监控实例启动所有设备的工作线程主线程等待退出信号收到退出信号时停止所有设备并清理资源该服务用于监控和维护系统硬件状态，确保硬件正常工作。 |
|---|



## fj_remotectrl



代码仓路径：http://git.fjdynamics.com/fjst_linux/fj_services/tree/master/fj_remotectrl

开机启动服务：rootfs_data/base-files/etc/systemd/system/fj_remotectrl.service

进程启动方式：/usr/local/bin/fj_remotectrl

主要实现功能：


## fj_webserver



代码仓路径：http://git.fjdynamics.com/fjst_linux/fj_services/tree/master/fj_webserver

开机启动服务：rootfs_data/base-files/etc/systemd/system/fj_webserver.service

进程启动方式：/usr/local/bin/fj_webserver

主要实现功能：

[fj_webserver_analysis.md]


## camera专项



日志文件：

/var/www/html/fjslam_data/logs/s2_camera.log

/var/www/html/fjslam_data/logs/s2_cam_client.log


### camera内核驱动



Todo待补充


### camera曝光驱动



http://git.fjdynamics.com/fjst_linux/rockchips/rk3588/linux5.10-release-v1.4.0-20231220    master分支

设备树配置：linux5.10-release-v1.4.0-20231220/rocksdk/kernel/arch/arm64/boot/dts/rockchip/fj-a4-r2112-v10.dts



| Plain Text    vio_status:vio-status{        compatible = "rockchip,vio-strobe";        strobe_pins = <&gpio1 RK_PD2 IRQ_TYPE_EDGE_RISING>;        status = "okay";    }; |
|---|


驱动代码：rocksdk/kernel/drivers/gpio/vio-strobe.c



| C++struct strobe_info{    int frame_num;    long nsec;    long sec;};static irqreturn_t strobe_gpio_irq(int irq, void *dev_id){     struct timespec64 tv;    struct sensor_strobe * sensor_strobe = (struct sensor_strobe *)dev_id;    ktime_get_real_ts64(&tv);        sensor_strobe->strobe_info.nsec = tv.tv_nsec;    sensor_strobe->strobe_info.sec = (long)tv.tv_sec;    sensor_strobe->strobe_info.frame_num = frame_num;        exp_event=1;        // 用于唤醒在等待队列上的进程    wake_up_interruptible(&_poll_drv_queue);    frame_num++;    return IRQ_HANDLED;}// 用户台进程读取对应的曝光触发时间戳信息static ssize_t strobe_read(struct file *filep, char __user * buf, size_t size, loff_t * offset){    struct sensor_strobe *sensor_strobe  = (struct sensor_strobe *)filep->private_data;    ssize_t ret;    if(size != sizeof(struct strobe_info)){        return -EINVAL;    }        wait_event_interruptible(_poll_drv_queue,exp_event);    ret = copy_to_user(buf, &sensor_strobe->strobe_info, sizeof(struct strobe_info));    exp_event = 0;    return ret;}// 用户态进程POLL时阻塞在此函数，当中断进入后唤醒时，此函数返回状态static __poll_t strobe_poll(struct file *filep, struct poll_table_struct * wait){    unsigned int mask = 0;        poll_wait(filep, &_poll_drv_queue, wait);    if (exp_event)        mask |= POLLIN | POLLRDNORM;        return mask;} |
|---|



### s2_video_capture



代码仓

master分支

配置文件：doc/s2_camera.xml



| XML    <!-- 双目摄像头 imx577 -->    <device_01_02>      <cam_on>0</cam_on>      <cam_snsRate>30</cam_snsRate>      <cam_saveRateCtl>2</cam_saveRateCtl>      <cam_jpgComp>0</cam_jpgComp>      <cam_with>4048</cam_with>      <cam_height>3040</cam_height>      <sensor_mode>3</sensor_mode>      <manu_mode>0</manu_mode>      <cam_pos>left and right</cam_pos>    </device_01_02>    <!-- 前视摄像头 sc132gs -->    <device_03>      <cam_on>1</cam_on>      <cam_frameRate>1</cam_frameRate>      <cam_jpgComp>90</cam_jpgComp>      <cam_with>1088</cam_with>      <cam_height>1280</cam_height>      <cam_pos>front</cam_pos>      <cam_rotate>270</cam_rotate>    </device_03> |
|---|


代码编译

步骤1：将代码拷贝到RK3588开发板

步骤2：进入工程目录并运行编译命令

mkdir -p build && cd build && cmake .. && make && cd ..

步骤3：将编译目标文件拷贝到指定的目录

mv build/s2_video_capture /usr/local/bin/s2_video_capture

步骤4：重启服务

killall s2_video_capture

软件架构

[data_flow.mmd]

[software_architecture.mmd]

启动方式：

rootfs_data代码仓，rk3588/r2308/etc/cfg/appmanager.json



| JSON    {            "disable": 0,            "name": "s2_video_capture",            "childs": 1,            "time_for_ready": 500,            "path": "/usr/local/bin/s2_video_capture",            "argv": [                "s2_video_capture"            ]    }, |
|---|


软件流程

关键代码

1）前视照片时间戳设置



| C++int record_vio_frame(void* jpg_data, int seq, size_t jpg_size){    int find = 0;    int queue_len = 0;    int idx = 0;    int ret = 0;    struct strobe_info_s event_node;    memclear(event_node);        queue_len = vio_queue_len();    if(queue_len <= 0){        VIO_WARN("queue_len:%d, seq:%d\n", queue_len, seq);        return -1;    }    VIO_PRINT("queue_len:%d, node:%d\n", queue_len, queue_len/sizeof(event_node));        for(idx = 0; idx < (queue_len/sizeof(event_node)); idx++){        ret = vio_queue_rm((char *)&event_node, sizeof(event_node));        if(ret == 0){            VIO_ERROR("vio ts queue empty, idx:%d\n", idx);        }        if(event_node.frame_num < seq){            continue;        }        // 查找接收到的照片时间戳，通过对齐曝光信号的照片序号与接收到的照片序号        // seq为通过V4L2驱动获取的照片帧序号        // event_node.frame_num为内核驱动获取到的曝光信号时的时间戳        if(seq == event_node.frame_num){            VIO_PRINT("->seq:%d, idx=%d.\n", event_node.frame_num, idx);            find = 1;            break;        }        if(idx > QUEUE_BLK){            VIO_ERROR("queue_len:%d, process restart?\n", queue_len);            break;        }    }    #ifdef ENABLE_TRANS_JPG     g_vio_jpg_data.chn = VIO_CHANNEL;    g_vio_jpg_data.sequence = event_node.frame_num;    g_vio_jpg_data.sec = event_node.sec;    g_vio_jpg_data.nsec = event_node.nsec;    g_vio_jpg_data.size = jpg_size;    memcpy(g_vio_jpg_data.data, jpg_data, jpg_size);    // 将照片信息保存到共享内存，并通过另外的线程发送给客户端    pthread_mutex_lock(&g_fifo_lock);    cam_fifo_put(TRANS_JPG_FIFO, &g_vio_jpg_data);    pthread_mutex_unlock(&g_fifo_lock);#endif |
|---|


运行日志

/mnt/s2_camera.log

[s2_camera.log]

功能调试

1）设置打印级别：cam_loglevel_set(CAM_LOG_DEBUG);

2）打开前视照片存储：CMakeLists.txt文件，取消add_definitions(-DVIO_SAVE_JPG)注释

增加前视照片打印日志功能



| C++static void cam_save_image(unsigned char *buff, unsigned int size,int chn, int count, long  sec,long nsec){    if (chn != 2) {        return;    }#ifdef VIO_SAVE_JPG    static double lastTs = 0;    double currTs, diffTs;    char name[256] = {'\0'};    currTs = sec * 1000.0 + nsec / 1000000.0;    if (lastTs != 0) {        diffTs = currTs - lastTs;        sprintf(name, "%s/ch%d_%d-%ld+%ld.jpg", g_data_path, chn, count, sec, nsec);        PRINT("file:%s diff=%.2f\n", name, diffTs);    } else {        PRINT("file: first frame, chn:%d, count:%d\n", chn, count);    }    lastTs = currTs;#endif} |
|---|


前视照片时间戳打印：

tail -f /mnt/s2_camera.log | grep "diff="

yuv转jpeg



| Shellrecord_thread_func (record.c:192)  └─> mpi_enc_run (mpi_enc.c:730)      └─> test_mpp_run (mpi_enc.c:744)  ← 当前函数          └─> record_func (record.c:129)  // record_frame 函数              └─> cam_fifo_put (shm_sem.c)  // 将JPEG数据放入FIFO              YUV420原始帧 (frame_buf->data)    ↓MPP硬件编码器    ↓JPEG编码数据 (packet)    ↓record_func回调 (record_frame)    ↓FIFO队列 (TRANS_JPG_FIFO)    ↓其他进程通过共享内存获取 |
|---|



### s2_video_client



1）代码仓  代码分支：master

编译生成so动态库，由ROS的s2_cam_client调用，用来获取图像

2）软件架构

配置文件：doc/s2_cam_client.xml

日志记录：/mnt/s2_cam_client.log

3）软件流程


### s2_cam_client



1）功能介绍

ROS 相机客户端库（s2_cam_lib），用于 S2/P2 扫描仪的双摄像头系统。主要功能包括：

双摄像头图像采集与处理

支持三路摄像头：左摄（ch0）、右摄（ch1）、前摄（ch2）

从底层 s2_video_capture 程序获取 JPEG 压缩图像数据

通过 FIFO 机制进行数据传输

多种工作模式

正常模式（VIDEO_MODE_TYPE_NORMAL）：常规视频录制和发布

激光雷达-相机标定模式（VIDEO_MODE_TYPE_LIDAR_CAM_CALIB）：用于标定

相机内参标定模式（VIDEO_MODE_TYPE_CAM_INTRINSIC_CALIB）：用于相机内参标定

多分辨率支持

4K：4048×3040

4K裁剪：2880×2880

2K：1984×1520

1080P（前摄）：1088×1280

帧率配置

支持 1Hz、2Hz、10Hz 等可配置帧率

相机模式支持：2K@60/90/120fps、4K@30/20/15fps

ROS 集成

发布压缩图像到 ROS 话题：

/camera/left/image_raw/compressed

/camera/right/image_raw/compressed

/camera/front/image_raw/compressed

提供 ROS 服务接口：

Video_mode：设置正常模式

Video_lidar_cam_calib_mode：设置激光雷达-相机标定模式

Video_cam_intrinsic_calib_mode：设置相机内参标定模式

Video_status：获取视频状态

图像处理功能

实时颜色图像下采样（使用 libjpeg-turbo 优化）

JPEG 解码与编码

图像尺寸自动识别与处理

2）代码仓

https://gerrit.fjdynamics.com/admin/repos/lidar-software,general  分支：origin/scan_submodule/s2_cam_lib

切换分支：git checkout -b scan_submodule/s2_cam_lib origin/scan_submodule/s2_cam_lib

代码目录结构：

s2_cam_lib/├── include/              # 头文件目录│   ├── s2_video_client.h    # 底层相机客户端接口（C接口）│   ├── video_record.h       # 视频录制类定义│   └── sys_log_file.h       # 日志系统├── src/                  # 源文件目录│   ├── main.cpp            # 主程序入口│   ├── s2_video_client.cpp # 视频客户端实现│   └── sys_log_file.cpp    # 日志系统实现├── srv_tools/            # 服务工具目录│   ├── s2_cam_srv.h        # 相机服务工具头文件│   └── s2_cam_srv.cpp      # 相机服务工具实现├── lib/                  # 库文件目录│   ├──          # ARM平台JPEG库│   ├──      # x86平台JPEG库│   └── camera_mode/        # 相机模式配置文件├── config/               # 配置文件目录└── CMakeLists.txt        # 构建配置

3）软件架构

日志输出：/fjslam_lib/ipc/lidarapp_log.txt

/tmp/s2_cam_client.log

4）软件流程


### s2_cam_srv



1）代码仓

https://gerrit.fjdynamics.com/admin/repos/lidar-software,general  分支：origin/scan_submodule/s2_cam_lib

切换分支：git checkout -b scan_submodule/s2_cam_lib origin/scan_submodule/s2_cam_lib

代码目录：srv_tools/s2_cam_srv.cpp


## lidar-code



代码下载

// 连接公司内网

/usr/local/bin/fj_execute wifi_connect_hotspot ''用户名" "密码"

// 确保可以ping通如下地址

ping 10.64.250.188

ping 10.64.250.199

// 本地做配置，让git使用默认账号访问

~/.ssh/config



| Plain TextHost 10.64.250.199  User loe.li |
|---|


// 确保当前登入的帐号和下载代码的帐号一致

su loe.li

ssh-keygen -o -t rsa -b 4096 -C "loe.li@fjdynamics.com"

cat /home/loe.li/.ssh/id_rsa.pub

拷贝key到gitlab网页

//配置git账号

git config --global user.name "loe.li"

git config --global user.email "loe.li@fjdynamics.com"

git clone "http://10.64.250.188:8081/lidar-code" && (cd "lidar-code" && mkdir -p git rev-parse --git-dir/hooks/ && curl -Lo git rev-parse --git-dir/hooks/commit-msg http://10.64.250.188:8081/tools/hooks/commit-msg && chmod +x git rev-parse --git-dir/hooks/commit-msg)

git checkout -b version/v10f/v1.0 origin/version/v10f/v1.0

git submodule sync

git submodule update --init

git submodule update --init --force  --recursive

git pull

安装依赖包

sudo apt-get update

// 解决cere依赖库找不到问题

sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-keys F42ED6FBAB17C654 // 修复GPG密钥问题

sudo apt-get install -y libceres-dev

// 解决nlohmann依赖库找不到问题

sudo apt-get install -y nlohmann-json3-dev

// 解决glog依赖库找不到问题

sudo apt-get install -y libgoogle-glog-dev

// 解决Glog找不到问题

ls -la /root/sdk/glog-0.7.1/build/install/lib/cmake/glog/

sudo rm /root/sdk/glog-0.7.1/build/install/lib/cmake/glog/GlogConfig.cmake && sudo ln -sf glog-config.cmake /root/sdk/glog-0.7.1/build/install/lib/cmake/glog/GlogConfig.cmake  // 创建符号链接

编译安装Livox SDK

// 自动生成消息头文件./devel/include/livox_ros_driver2目录，CustomMsg.h+CustomPoint.h

cd xxx/lidar-code && source /opt/ros/noetic/setup.bash && catkin_make -DCATKIN_WHITELIST_PACKAGES="livox_ros_driver2" install

编译安装Hesai SDK

cd xxx/lidar-code && source /opt/ros/noetic/setup.bash && catkin_make -DCATKIN_WHITELIST_PACKAGES="hesai_ros_driver" install

编译安装fjslam_msg

cd xxx/lidar-code && source /opt/ros/noetic/setup.bash && catkin_make -DCATKIN_WHITELIST_PACKAGES="fjslam_msgs" install

执行编译（注意：以root账号执行）

//环境变量

source /opt/ros/noetic/setup.bash

// 执行编译（全部编译）

sudo chown -R loe.li:loe.li build devel

catkin_make -DCATKIN_WHITELIST_PACKAGES="" install

// 单独编译（只编fjslam_api）

catkin_make -DCATKIN_WHITELIST_PACKAGES="fjslam_api" 2>&1 | tee /tmp/fjslam_api_build.log

strip ./install/lib/fjslam_api/fjslam_api_node  //编译结束后去掉调试信息

目录替换

将lidar-code编译后生成的install目录整体拷贝复制到/fjslam_lib/fjslam_alg目录

注意：/fjslam_lib/fjslam_alg目录多的文件夹和文件不要删除掉

代码提交

解决措施：



| Bash1）安装 Gerrit 提交钩子（hook）gitdir=$(git rev-parse --git-dir)f="$gitdir/hooks/commit-msg"curl -o "$f" "http://10.64.250.188:8081/tools/hooks/commit-msg"chmod +x "$f"2. 给当前提交补上 Change-Idgit commit --amend --no-edit3. 再次推送git push origin HEAD:refs/for/version/v100f/v1.0 |
|---|


4）更新软件

将lidar-code/install目录下的所有文件统一替换到单板的/fjslam_lib/fjslam_alg/目录下



| Plain Text# 【step1】编译环境上整体打包cd lidar-codetar -zcvf install.tar.gz install/# 【step2】拷贝到单板/root/目录/root/install.tar.gz# 【step3】备份原工程并解压缩mv /fjslam_lib/fjslam_alg/ /fjslam_lib/fjslam_alg_bak/tar -zxvf install.tar.gz -C /fjslam_lib/cp -Rf install/* fjslam_alg/chmod +x -Rf fjslam_alg/# 【step4】重启运行reboot -f |
|---|


5）调试说明



| 进程名称 | 更新方式 | 日志 |
|---|---|---|
| fjslam_api_node | mv /root/fjslam_api_node /fjslam_lib/fjslam_alg/lib/fjslam_api/fjslam_api_node chmod +x /fjslam_lib/fjslam_alg/lib/fjslam_api/fjslam_api_node ps aux | grep fjslam_api_node | grep -v grep rosnode list pkill -9 -f fjslam_api_node ps aux | grep fjslam_api_node | grep -v grep cd / && source /opt/ros/noetic/setup.bash 2>/dev/null; nohup /fjslam_lib/fjslam_alg/lib/fjslam_api/fjslam_api_node __name:=fjslam_api_node & rosnode list rosnode info /fjslam_api_node  ps aux | grep fjslam_api // coredump文件 /tmp/core_dump_fjslam_api_node // 查看coredump信息 gdb /fjslam_lib/fjslam_alg/lib/fjslam_api/fjslam_api_node /tmp/core_dump_fjslam_api_node | /fjslam_lib/ipc/lidarapp_log.txt |
| lidar_cam_joint_calibration | 黄旭负责 |  |



## lidar-slam



https://new-gerrit.fjdynamics.com/admin/repos/lidar-slam,branches

代码下载：

git clone "ssh://loe.li@10.64.250.199:29418/lidar-slam" && (cd "lidar-slam" && mkdir -p git rev-parse --git-dir/hooks/ && curl -Lo git rev-parse --git-dir/hooks/commit-msg http://10.64.250.199:8081/tools/hooks/commit-msg && chmod +x git rev-parse --git-dir/hooks/commit-msg)

git checkout -b r2112_v10f_dev origin/r2112_v10f_dev

在lidar-code代码工程全编后，生成的可执行文件：otter


## 子仓修改提交到新分支



// 总工程根目录下，查看子仓状态

git submodule status

// 修改子仓库分支名称

vi .gitmodule

// 同步git配置并更新子模块

git submodule sync src/otter  ---> 改为实际的子仓库路径

cd src/otter

git fetch origin && git checkout r2112_v10f_dev && git pull origin r2112_v10f_dev  --->改为实际的新分支名称


## API接口文档


# 关键方案设计


## 支持低功耗管理



Todo


## 系统初始化流程


### 算法板启动流程(RK3588)



[bootup.txt]

[r2308_ota_包功能与启动逻辑分析.md]



| Thrift系统启动 (systemd)    ↓rc-local.service    ↓ (执行 /etc/rc.local)PWM 初始化 (IMU 同步 PWM)    ↓fj_sysinit.service    ↓ (执行 /usr/local/sbin/sysinit.sh)系统初始化：  - 创建目录结构（/mnt/upload_logs日志上传 /mnt/rotate_logs日志轮转）  - 初始化 LED（/usr/local/sbin/leds.sh）  - 产品配置（根据产品型号进行特定配置/设置网络参数/配置主机名）  - UCI 配置  - 系统配置合并  - 清理临时文件    ↓并行启动以下服务（都依赖 fj_sysinit）：    ├── fj_appmanager.service    │   ├── 执行 `ldconfig` 更新库缓存    │   ├── 安装驱动 (devctrl.sh)    │   └── 启动应用管理器（/etc/cfg/appmanager.json）    │   └── 根据配置启动应用（当前只有 `io_services`，但已禁用）    │    ├── fj_networks.service    │   └── 网络管理/配置网络接口    │    ├── fj_discovery.service    │   └── 设备发现 (端口 29527)    │    ├── fj_webserver.service    │   └── Web 服务器    │    ├── fj_hostapd.service    │   └── WiFi AP    │    ├── fj_remotectrl.service    │   └── 远程控制    │    └── fj_watchdog.service (已禁用)        └── 看门狗## 服务依赖关系multi-user.target    │    ├── fj_sysinit.service (After: rc-local.service)    │    ├── fj_appmanager.service    │   ├── After: fj_sysinit.service    │   ├── Requires: network.target    │   └── Before: rosbridge_server.service    │    ├── fj_networks.service    │   └── After: fj_sysinit.service    │    ├── fj_discovery.service    │   └── After: fj_sysinit.service    │    ├── fj_webserver.service    │   └── After: fj_sysinit.service    │    ├── fj_hostapd.service    │   └── After: fj_sysinit.service    │    ├── fj_remotectrl.service    │   └── After: fj_sysinit.service    │    └── fj_watchdog.service (已禁用)        └── After: fj_sysinit.service       ### 服务启用/禁用机制**禁用方式**：在 `/etc/service/` 目录下创建 `.disable` 文件**当前禁用的服务**：- `fj_watchdog.service` - 看门狗- `fj_cosupload.service` - COS 上传- `fj_uvcstreamer.service` - UVC 流媒体 |
|---|



### 接口板启动流程(SC206E)



Todo


## 板间通信方案



串口：通信命令字交互

USB：1）点云数据上报；2）前视预览视频流拉取


### 1) 串口命令交互



场景：在usb通路不通时，通过串口与算法板做交互

详见通信接口设计：


### 2) USB板间通信



1）底层：USB 虚拟网卡驱动

RNDIS驱动+ socket套接字通信

说明：1）SC206E接口板目前已经支持；

2）RK3588算法板已支持虚拟网口；

3）SC206E可以通过DHCP动态获取IP地址；

2）上层：MQTTS协议/Websocket

a）MQTT订阅/发布：IP  Port 1883

b）websocket接口定义


## 系统固件升级


### 1）算法板应用升级



OTA升级机制



| Markdown**文件**：`/usr/local/sbin/vehicle_ota.sh`**功能**：1. 验证升级包（文件名、MD5）2. 备份当前配置3. 安装 DEB 包（`dpkg -i --force-overwrite`）4. 恢复网络配置5. 保存升级包到 `/mnt/vehicle_now.deb`6. 同步文件系统7. 卸载所有文件系统8. 重启系统 |
|---|


升级日志：/mnt/s2_ota_update.log


### 2）算法板固件线刷



固件下载步骤

1 将带扇热片的板子拆下来单独烧录（原因是：下面两款板子接上后会导致烧录口供电不足而出现烧录失败问题）

2 按上MASKROM1按键-》接上typeC口-》进入烧录模式；

3 使用烧录软件烧录；


### 3）接口板应用升级



算法板

通过web页面升级deb包（仅调试）

通过手簿App升级zip包



|  |  |
|---|---|


zip包含如下部分：

1）Img: 不是系统完整包，内核增量包（Allon.Wang王荣），主要包含相机部分驱动改动；

http://git.fjdynamics.com/fjst_linux/rockchips/rk3588/linux5.10-release-v1.4.0-20231220

2）Deb: Rootfs_data工程编译出来的系统deb安装包（Ken.Chen陈孝顺）

http://git.fjdynamics.com/fjst_linux/rootfs_data   r2112_v10f_dev分支

3）bin: MCU固件（Len.Zhang张建科）

不用关注，V10F项目没有MCU单片机器件

zip包打包工程：

方法一：通过手动压缩方法二：web自动构建（找Ken.Chen开通权限）

h

软件升级方案逻辑

http://192.168.32.133:8081/admin/repos/lidar-code,general   分支：

git clone "ssh://loe.li@192.168.32.133:29418/lidar-code" && scp -p -P 29418 loe.li@192.168.32.133:hooks/commit-msg "lidar-code/.git/hooks/"

git checkout -b version/p2/v1.0 origin/version/p2/v1.0

升级逻辑

src/fjslam_api/src/fjslam_api.cpp   FjslamApiROS::SoftwareupdateCallback

接口板

Todo


## 支持前摄预览



1）硬件连接



|  |  |
|---|---|


2）软件方案

rk3588支持websocket协议拉取前视摄像头画面

admin  Fj@sz%admin#502

如下为直连电脑时，在电脑端拉流的方法：

手簿拉流需要打通手簿到rk3588之间的路由，让手簿可以直接访问rk3588网口；


## 支持算法板供电



背景：原扫描仪板子有MCU管理上下电和USB通路，V10F板子已去掉，需要使用SC206E接口板控制；


### 1）扫描仪MCU功能（原方案）


#### a）硬件连接


#### b）软件流程



ssh://192.168.32.133:29418/lidar-software

Todo待梳理


### 2）V10F新板对应功能（新方案）


#### a）硬件连接



Todo


#### b）软件流程



RK3588上下电逻辑

a）系统供电，按下面板电源键后，SC206E智能模组上电；

b）SC206E GPIO57 <---> SYS_PWR_EN_H，使能PL5501(升压芯片)，输出12V 3A；

c）SC206E CAM2_PWDN <---> MCU_CORE_PWREN，控制MP8756整流降压芯片，输出12V->4V；

此电压用于给RK3588核心板供电；

d）当需要控制RK3588下电时，控制MCU_CORE_PWREN停止给RK3588供电；


## 支持算法板连网


### 1）扫描仪实现方案



扫描仪通过外挂AP wifi/bt模组实现，主要实现功能如下：

AP wifi模组使用：

1）手簿/PC与RK3588通信，Android/IOS应用，

2）扫描的数据通过wifi下载；

3）PC web页面访问，设备管理/拉流；

4）连接热点后访问网络，做远程调试；

AP BT蓝牙功能（备选通路）

当wifi连接不上时会使用到；


### 2）V10F新板实现方案



已摸底此技术方案可行；


## 支持固件归一化


### 接口板



1) 硬件差异化详情

点击图片可查看完整电子表格


## 支持可维可测


### 支持算法板日志下载



方式一：web近端查看

http://10.33.68.254:880

方式二：手簿App下载

http://10.33.68.254

下载的日志压缩包解压密码：fjdynamics


### 支持远程连接功能



N2N/FRP/Headstail

[该类型的内容暂不支持下载]


## 支持时间同步


### 1）时间同步原理


#### a）PPS+GPRMC


#### b）PTP时间同步



IEEE 1588v2.0 UDP/IP 网络协议同步

https://sourceforge.net/projects/linuxptp/files/v3.1/linuxptp-3.1.1.tgz/download

如何在Linux上实现PTP时间同步？

https://livox-wiki-cn.readthedocs.io/zh-cn/latest/tutorials/new_product/common/time_sync.html#ptp


### 2）扫描仪时间同步


#### a）硬件连接



时间同步讨论录屏

https://fjdynamics.feishu.cn/minutes/obcnvctsk71ezk94n7o67k67


#### b）软件流程



PPS时间同步逻辑

https://gerrit.fjdynamics.com/admin/repos/lidar-software,general   scan_submodule/pps_service分支

[calibration_pps_analysis.md]

内核驱动

http://git.fjdynamics.com/fjst_linux/rockchips/rk3588/linux5.10-release-v1.4.0-20231220  master分支

rocksdk/kernel/drivers/pps/clients/pps-gpio.c

雷达模组时间同步

详见JT128模组文档


### 3）V10F时间同步


#### 方案一（优先调测）



优点：与原扫描仪方案保持一致，调测耗时短，可以快速验证，在精度达标可采用此方案！；

缺点：1）可能存在数据不同步问题导致的精度变差，如有问题需调整硬件切换到备选方案二验证；

2）CAM1/CAM2/CAM3三路摄像头即使采用动态补偿算法得出真实生成时间戳，单照片数据与雷达/IMU/RTK数据无法保证完全对齐，存在不同步问题；

1）RTK板卡搜星

时间同步说明：

1 RTK PPS信号提供给RK3588/IMU/Lidar;

2 RTK COM1 -> RK3588 UART0通路发送GPRMC，实现RK3588系统时间同步；

3 RTK COM1(Tx) -> Lidar Rx通路发送GPRMC，实现Lidar系统时间同步；

5 RTK COM2 -> IMU COM3通路发送GPRMC，实现IMU系统时间同步；

6 CAM1和CAM2通过XVS时间双目着色照片同步，CAM1 STROBE SYNC1  -> RK3588，曝光起始信号，并通过曝光结束信号对每帧照片时间戳动态补偿，生成准确的照片生成时间；

7 CAM3 STROBE SYNC2  -> RK3588，曝光起始信号，并通过曝光结束信号对每帧照片时间戳动态补偿，生成准确的照片生成时间；

8 最后在RK3588上通过时间戳对齐各路数据；

2）RTK板卡未搜星

时间同步说明：

1 RK3588模拟PWM秒脉冲，并发送给Lidar和IMU；

2 Lidar系统时间同步：1）RK3588(UART Tx) -> Lidar Rx通路发送模拟GPRMC报文；

2）RK3588 ETH -> Lidar ETH通路发送PTP协议报文；

3 RK3588 UART5 -> IMU COM2通路发送模拟GPRMC报文，实现IMU系统时间同步；

4 CAM1和CAM2通过XVS时间双目着色照片同步，CAM1 STROBE SYNC1  -> RK3588，曝光起始信号，并通过曝光结束信号对每帧照片时间戳动态补偿，生成准确的照片生成时间；

5 CAM3 STROBE SYNC2  -> RK3588，曝光起始信号，并通过曝光结束信号对每帧照片时间戳动态补偿，生成准确的照片生成时间；

6 最后在RK3588上通过时间戳对齐各路数据；


#### 方案二（Evt硬同步）



优点：1）RTK/IMU数据通过event触发，可以保证完全同步；

缺点：1）雷达数据不是使用RK3588 GPIO3-D0信号实时触发出来的，天然存在与RTK/IMU不同步问题；

2）CAM1/CAM2/CAM3三路摄像头即使采用动态补偿算法得出真实生成时间戳，单照片数据与雷达/IMU/RTK数据无法保证完全对齐，存在不同步问题；

1）RTK板卡已搜星

时间同步说明：

1 RTK PPS -> Lidar PPS和RTK COM1 -> Lidar Rx，实现激光雷达同步到板卡UTC时间；

2 RTK PPS -> RK3588 GPIO3_D3和RTK COM1 -> RK3588 UART0，实现RK3588同步到板卡UTC时间；

3 RTK PPS -> IMU PPS和RTK COM2 -> IMU COM3，实现IMU同步到板卡UTC时间；

4 RK3588 GPIO3-D0 -> RTK EVT和RK3588 GPIO3-D0 -> IMU EVT，RK3588通过分频PPS信号，主动触发RTK和IMU生成合适频率的数据，通过数据序号和时间戳进行数据对齐；

5 CAM1和CAM2通过XVS时间双目着色照片同步，CAM1 STROBE SYNC1  -> RK3588，曝光起始信号，并通过曝光结束信号对每帧照片时间戳动态补偿，生成准确的照片生成时间；

6 CAM3 STROBE SYNC2  -> RK3588，曝光起始信号，并通过曝光结束信号对每帧照片时间戳动态补偿，生成准确的照片生成时间；

7 最后在RK3588上通过时间戳对齐各路数据；

2）RTK板卡未搜星

时间同步说明：

1 RK3588网口 -> Lidar网口，通过PTP时间同步协议，让雷达同步到RK3588本地时间；

2 RK3588 GPIO3-D0 -> RTK EVT，RK3588 GPIO3-D0 -> IMU EVT，RK3588按照合适的频率触发event信号，并记录首次触发的本地时间戳，根据RTK和IMU返回的Event报文的序号，可以转换出RTK和IMU数据的产生时间戳；

3 CAM1和CAM2通过XVS时间双目着色照片同步，CAM1 STROBE SYNC1  -> RK3588，曝光起始信号，并通过曝光结束信号对每帧照片时间戳动态补偿，生成准确的照片生成时间；

4 CAM3 STROBE SYNC2  -> RK3588，曝光起始信号，并通过曝光结束信号对每帧照片时间戳动态补偿，生成准确的照片生成时间；

5 最后在RK3588上通过时间戳对齐各路数据；


## 支持点云处理


### 1）点云需要的原始数据


#### a）激光雷达


##### 型号对比



雷达选型


##### MID-360（P2）



【Livox】安装Livox-ros-driver2_livox ros driver-CSDN博客

代码编译



| Plain Textcd /home/loe.li/R2112_V100F/lidar-code-new/lidar-code && source /opt/ros/noetic/setup.bash && catkin_make -DCATKIN_WHITELIST_PACKAGES="livox_ros_driver2" 2>&1 |
|---|


SDK

https://github.com/Livox-SDK/Livox-SDK2

集成说明：

Livox-Mid-360激光雷达配置_mid360-CSDN博客

官方文档

https://livox-wiki-cn.readthedocs.io/zh-cn/latest/introduction/production.html

[Livox Mid-360S激光雷达产品技术规范与说明.pdf]

点击图片可查看完整电子表格

点云数据

MID-360通信端口如下：

报文协议格式：

点击图片可查看完整电子表格

数据类型0-IMU数据

点击图片可查看完整电子表格

数据类型1-单回波直角坐标数据格式

点击图片可查看完整电子表格

数据类型2-单回波直角坐标数据格式(16bit)：

点击图片可查看完整电子表格

数据类型3-单回波球坐标数据格式:

点击图片可查看完整电子表格

控制指令

协议格式

点击图片可查看完整电子表格

指令ID列表

点击图片可查看完整电子表格

交互流程

内置 IMU 型号： ICM40609

雷达驱动

https://github.com/Livox-SDK/livox_ros_driver2

驱动通过网口获取雷达数据和IMU数据，通过ROS publish接口发布出来，最后被SLAM算法消费掉

[livox_ros_driver2_架构分析.md]


##### JT128（V100F）



1）官网资料：

https://github.com/HesaiTechnology/HesaiLidar_SDK_2.0

https://www.hesaitech.com/cn/product/jt128/   产品介绍

https://hesaitechnology.github.io/dev/zh/docs/how_to_guides/PandarView/  PandarView使用手册

[JT128_用户手册_J01-zh-250920.pdf]

2）驱动代码：

git clone --recurse-submodules https://github.com/HesaiTechnology/HesaiLidar_ROS_2.0.git

[HesaiLidar_SDK_架构分析.md]

代码编译（单独编译sdk）



| Markdown# 0. Install dependenciessudo apt update && sudo apt install -y libpcl-dev libpcap-dev libyaml-cpp-dev openssl# 1. Navigate to source directorycd HesaiLidar_SDK_2.0cd HesaiLidar_SDK_2.0# 2. Create build directory and navigate to build directorymkdir -p build && cd build# 3. Configure project with Cmake#    - Add -DCMAKE_BUILD_TYPE=Release for optimized compilationcmake -DCMAKE_BUILD_TYPE=Release ..# 4. Compile SDK#    - Use -j$(nproc) to utilize all CPU coresmake -j$(nproc) |
|---|


功能集成（如何集成到代码中）

【步骤1】官网下载SDK和ROS驱动

ROS

https://github.com/HesaiTechnology/HesaiLidar_ROS_2.0

SDK

https://github.com/HesaiTechnology/HesaiLidar_SDK_2.0

【步骤2】更新代码到lidar-code目录

3）ROS代码

官网代码

https://github.com/HesaiTechnology/HesaiLidar_ROS_2.0



| Plain Text// 环境sudo apt-get updatesudo apt-get install libboost-all-devsudo apt-get install -y libyaml-cpp-dev// 编译cd lidar-codesource /opt/ros/noetic/setup.bashcatkin_make -DCATKIN_WHITELIST_PACKAGES="Hesai_ros_driver"ls -l devel/lib/hesai_ros_driver/hesai_ros_driver_node //编出输出// 上电echo 255 > /sys/class/leds/lidar-pwr/brightnessping 192.168.1.201// 运行(方式1)/usr/local/bin/fj_execute lidar_jt128_load// 运行(方式2)cd /root/hesai_ros_drvsource devel/setup.bashroslaunch hesai_ros_driver start.launch// 查看点云数据&IMU数据rostopic echo /lidar_pointsrostopic echo /lidar_imu |
|---|


流程梳理

[HesaiLidar_ROS_架构分析文档.md]

关键结构

点云数据：



| Plain Textvoid FjslamApiROS::LidarCallback_jt128(const sensor_msgs::PointCloud2::ConstPtr& lidarMsg)/opt/ros/noetic/include/sensor_msgs/PointCloud2.hnamespace sensor_msgs{template <class ContainerAllocator>struct PointCloud2_{  typedef PointCloud2_<ContainerAllocator> Type;  PointCloud2_()    : header()  // 消息头（时间戳、坐标系等）    , height(0) // height: 点云高度（2D 组织时为行数，1D 时为 1）    , width(0)  // 点云宽度（点的数量）    , fields()  // 点字段描述（x, y, z, intensity 等）    , is_bigendian(false) // 字节序标志    , point_step(0)       // 每个点的字节数    , row_step(0) // 每行的字节数    , data()    // 点云数据（二进制 blob）    , is_dense(false)  { // 是否无无效点    }  PointCloud2_(const ContainerAllocator& _alloc)    : header(_alloc)    , height(0)    , width(0)    , fields(_alloc)    , is_bigendian(false)    , point_step(0)    , row_step(0)    , data(_alloc)    , is_dense(false)  {  (void)_alloc;    }   typedef  ::std_msgs::Header_<ContainerAllocator>  _header_type;  _header_type header;   typedef uint32_t _height_type;  _height_type height;   typedef uint32_t _width_type;  _width_type width;   typedef std::vector< ::sensor_msgs::PointField_<ContainerAllocator> , typename std::allocator_traits<ContainerAllocator>::template rebind_alloc< ::sensor_msgs::PointField_<ContainerAllocator> >> _fields_type;  _fields_type fields;   typedef uint8_t _is_bigendian_type;  _is_bigendian_type is_bigendian;   typedef uint32_t _point_step_type;  _point_step_type point_step;   typedef uint32_t _row_step_type;  _row_step_type row_step;   typedef std::vector<uint8_t, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<uint8_t>> _data_type;  _data_type data;   typedef uint8_t _is_dense_type;  _is_dense_type is_dense;  typedef boost::shared_ptr< ::sensor_msgs::PointCloud2_<ContainerAllocator> > Ptr;  typedef boost::shared_ptr< ::sensor_msgs::PointCloud2_<ContainerAllocator> const> ConstPtr;}; // struct PointCloud2_ |
|---|


IMU数据



| Plain Text/opt/ros/noetic/include/sensor_msgs/Imu.hnamespace sensor_msgs{template <class ContainerAllocator>struct Imu_{  typedef Imu_<ContainerAllocator> Type;  Imu_()    : header() // 消息头（时间戳、坐标系等）    , orientation() //  四元数表示的姿态（geometry_msgs::Quaternion）    , orientation_covariance() // 姿态协方差矩阵（9 元素数组，按行主序）    , angular_velocity() // 角速度（geometry_msgs::Vector3，单位：rad/s）    , angular_velocity_covariance() // 角速度协方差矩阵（9 元素数组）    , linear_acceleration() //  线性加速度（geometry_msgs::Vector3，单位：m/s²）    , linear_acceleration_covariance()  { // 线性加速度协方差矩阵（9 元素数组）      orientation_covariance.assign(0.0);      angular_velocity_covariance.assign(0.0);      linear_acceleration_covariance.assign(0.0);  }  Imu_(const ContainerAllocator& _alloc)    : header(_alloc)    , orientation(_alloc)    , orientation_covariance()    , angular_velocity(_alloc)    , angular_velocity_covariance()    , linear_acceleration(_alloc)    , linear_acceleration_covariance()  {  (void)_alloc;      orientation_covariance.assign(0.0);      angular_velocity_covariance.assign(0.0);      linear_acceleration_covariance.assign(0.0);  }   typedef  ::std_msgs::Header_<ContainerAllocator>  _header_type;  _header_type header;   typedef  ::geometry_msgs::Quaternion_<ContainerAllocator>  _orientation_type;  _orientation_type orientation;   typedef boost::array<double, 9>  _orientation_covariance_type;  _orientation_covariance_type orientation_covariance;   typedef  ::geometry_msgs::Vector3_<ContainerAllocator>  _angular_velocity_type;  _angular_velocity_type angular_velocity;   typedef boost::array<double, 9>  _angular_velocity_covariance_type;  _angular_velocity_covariance_type angular_velocity_covariance;   typedef  ::geometry_msgs::Vector3_<ContainerAllocator>  _linear_acceleration_type;  _linear_acceleration_type linear_acceleration;   typedef boost::array<double, 9>  _linear_acceleration_covariance_type;  _linear_acceleration_covariance_type linear_acceleration_covariance;  typedef boost::shared_ptr< ::sensor_msgs::Imu_<ContainerAllocator> > Ptr;  typedef boost::shared_ptr< ::sensor_msgs::Imu_<ContainerAllocator> const> ConstPtr;}; // struct Imu_ |
|---|


4）代码编译

# 【step1】下载代码git clone --recurse-submodules https://github.com/HesaiTechnology/HesaiLidar_SDK_2.0.git或在lidar-code工程进入已下载的目录

cd lidar-code/HesaiLidar_SDK_2.0

# 【step2】编译环境# 进入ROS docker环境

sudo docker exec -it fj-cross-compiler-1804 /bin/bashsudo apt update && sudo apt install -y libpcl-dev libpcap-dev libyaml-cpp-dev opensslcd /mnt/sdb1/code/lidar-code/HesaiLidar_SDK_2.0mkdir -p build && cd build

# 【step3】编译修改

vi ../CMakeLists.txt

# 【step4】执行编译cmake -DCMAKE_BUILD_TYPE=Release ..make -j2

调试问题

原因为软件版本太低，About-》确保版本大于等于2.1.8

问题调测记录


#### b）IMU模块


#### c）RTK模块


### 2）扫描仪点云处理方案（原方案）


#### a）硬件说明



激光雷达：Mid-360

https://livox-wiki-cn.readthedocs.io/zh-cn/latest/tutorials/new_product/mid360/mid360.html#


#### b）软件流程



https://gerrit.fjdynamics.com/admin/repos/lidar-slam,general

git clone "ssh://loe.li@192.168.32.133:29418/lidar-slam" && scp -p -P 29418 loe.li@192.168.32.133:hooks/commit-msg "lidar-slam/.git/hooks/"           otter_scan分支

[软件架构与数据流分析.md]

[激光雷达数据格式分析.md]

建图主逻辑(配合流程可以确定相应功能对应的代码行数)

[MappingProcess_run建图主流程.txt]


### 3）V10F新板对应功能（新方案）


#### a）硬件说明



型号：禾赛JT128

[JT128_用户手册_J01-zh-250920.pdf]

禾赛点云后处理软件：pandarView2  https://www.hesaitech.com/cn/downloads

禾赛软件开发工具包（SDK）、ROS 驱动   https://github.com/HesaiTechnology

上位机软件：LidarUtilities


#### b）软件流程



总体思路：1）RK3588算法板侧做好时间同步+数据采集+结果计算+结果发布；

2）SC206E接口板侧做命令透传+通道建立；

3）手簿App侧做业务功能，直接从算法侧获取点云计算结果；


## 支持拍照测量



1）整体软件交互流程

备注：当前sc132hgs前视摄像头130w像素，分辨率1280*1088，后续会更换为imx587 800w像素

2）前视照片时间戳获取

a）内核驱动：

#define VIO_DEVICE "/dev/sc132gs-strobe"


## 支持点云扫描



日志记录

/fjslam_lib/ipc/lidarapp_log.txt

rm /tmp/lidarapp_log.txt;tail -f /fjslam_lib/ipc/lidarapp_log.txt | tee /tmp/lidarapp_log.txt

[一次扫描测量完整日志.txt]

软件流程

[cursor_fjslam_api_node_cpp.md]

点击图片可查看完整电子表格


# 产测方案



Todo


# 沟通地图


## P2项目



点击图片可查看完整电子表格


## V100项目



点击图片可查看完整电子表格

V100项目


# 参考文档



1 扫描仪产品需求规格

2 竞品调研报告

3 ROS操作系统

[该类型的内容暂不支持下载]

[该类型的内容暂不支持下载]

[该类型的内容暂不支持下载]

4 Livox扫描特性介绍

[该类型的内容暂不支持下载]

5 应用方案说明
