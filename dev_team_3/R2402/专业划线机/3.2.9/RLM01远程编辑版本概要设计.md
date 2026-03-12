# RLM01远程编辑版本概要设计

Source: `RLM01远程编辑版本概要设计.pdf`

## Page 1

RLM01远程编辑版本概要设计
1.远程编辑交互
1.划线机编辑路规渲染点请求指令
数据类型
扩展字段 元包字段 说明
命令包 lineEdit string
发送端
（
pp）
a
接收端 应答包
vectorId string
m
a
pMode int
a
ck ⸺ 返回码
0：成功
1：失败
m
arkPoints string
2.划线机编辑路规下发指令
数据类型
扩展字段 元包字段 说明
命令包 lineEdit string
发送端
（
pp）
a
vectorId string
m
a
pMode int
editType int 0:新增 1:替换（渲染时用1即可)
newN
a
me (只在editType为0时有效）
ext struct 拓展

## Page 2

接收端 应答包
a
ck ⸺ 返回码
0：成功
1：失败
3.划线机点位编辑指令
数据类型
扩展字段 元包字段 说明
命令包 vectorId string
发送端
（
pp）
a
接收端 应答包
editType int 0:新增 1:替换（渲染时用1即可)
newN
a
me string (只在editType为0时有效）
locPoint json
type int 0:渲染 1:生成
isC
b
ali
ra
tion int 0: 未校准 1: 已校准
ext struct 拓展
a
ction Int 0:编辑 1:校准
a
ck ⸺ 返回码
0：成功
1：失败
m
arkPoints
(type=0时回
复)
string
4.划线机任意线段截取指令
数据类型
扩展字段 元包字段 说明
命令包 vectorId string
发送端
（
pp）
a

## Page 3

接收端 应答包
su
bStep json
type int 0:渲染 1:生成
a
ck ⸺ 返回码
0：成功
1：失败
newN
a
me string
string
m
arkPoints
(type=0时回
复)
2.物模型修改
RLM01【远程编辑划线地图】方案及物模型调整
