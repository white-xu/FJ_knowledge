# NTRIP无感接入概要设计

Source: `NTRIP无感接入概要设计.pdf`

## Page 1

NTRIP无感接
入概要设计
prd： 网络RTK配置NTRIP无感使用-RLM01项目最小闭环
接
口：http://torn
a
-dev.fjd
a
c.com/#/sh
are/je24ey8L/32QEV9p2
1.车机 Keith.Ke
b
1.1代理通道
接
口:st
a
tic String get sen d N t r ipC on f ig =>
'${CommonEnv()
b
.
aseURL.
b
iz}/
arklink/
arklink-
usiness/mower/console/inner/ntripWithSN/notify';
选择代理通道就调用这个接
口让车机接
入代理通道同时改变物模型的状态（物模型待定）
1.2个人NTRIP
选择个人ntrip就走原有的蓝牙流程
这边需要新增逻辑当记录用户输入的ntrip时需要本地另外记住密码以备后续使用
2.v4e Alex.Liu
2.1代理通道
2.1.1
发送ntirp退出指令让车机退出ntirp（接
接
口：specialControl 29
口已有）

## Page 2

2.1.2
手机获取代理通道账号密码，填充进v4e走原有v4e登陆流程（接
口待定）
接
口:/console/inner/ntripWithSN/records
2.2个人NTRIP
2.2.1
发送ntirp退出指令让车机退出ntirp（接
口已有）（同上）
2.2.2
这边v4e ntirp页面记录使用上面车机的记录，同时使用本地密码登陆
这边需要把v4e连接页面的账号列表切换成本地车机连接的那个账号列表
3车机和手机切换 Alex.Liu
3.1车机切v4e
同2.2
3.2v4e切车机
3.2.1 代理通道

## Page 3

v4e先退出登陆再发1.1的接
口
3.2.2个人NTRIP
v4e先退出登陆
通过物模型让车机走恢复指令 31
