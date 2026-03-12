# SQ问题AI修复方法

Source: `SQ问题AI修复方法.pdf`

## Page 1

SQ问题AI修复方法
一、导出问题json
1.进入SQ项目对应的网站，选择问题选项卡
2.按
F12打开网页开发者工具
，选择网络选项卡
3.刷新网页获取问题列表json，问题列表为se
arch开头的json

## Page 2

二、.将json简化为excel
1.复制获取到的json，在电脑上新建该内容的json文件
2.打开附件中的python脚本，配置导入json路径与导出excel路径

## Page 3

3.运行生成excel
三、通过
ai修改对应内容
1.复制excel表格中的内容，让
ai快捷修复，参考提示词如下：

## Page 4

2.检查修复内容
注意事项
1.可以一次导入多条问题给
ai，但建议数量不要过多防止上下文过长导致出现问题
2.SQ的问题列表一次展示100个，需点击下面的更多才可以展示后续的。可以一次导100个先处理。
附件
issues_json_to_excel.py
示例issues.json
示例issues.xlsx
