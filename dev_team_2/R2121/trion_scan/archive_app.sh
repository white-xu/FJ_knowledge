#!/bin/bash

# ------------ 使用说明 ----------- #
# 使用方法: 
#   1. 通过环境变量: UPLOAD_PACKAGE=true/false ./archive_app.sh
#   2. 通过参数: ./archive_app.sh --upload-package=true/false
#   3. 默认行为: ./archive_app.sh (默认上传包)
# 参数说明:
#   UPLOAD_PACKAGE: 是否上传包 (true/false，默认为true)
#   示例: UPLOAD_PACKAGE=false ./archive_app.sh  # 只打包不上传
#   示例: ./archive_app.sh --upload-package=false  # 只打包不上传
#   示例: ./archive_app.sh  # 默认打包并上传
# --------------------------------- #

# ------------ 指定参数 ----------- #
# 环境类型
envName="prod"; # test prod

# app版本号
appVersion="3.5.2";

# build号
appBuildNumber=1;

# 当前目录
curDir=$(cd `dirname $0`; pwd);

# 参数处理函数
parseArguments() {
    uploadPackage="true"  # 默认值
    notifyFeishu="true"   # 默认通知飞书
    
    # 处理命令行参数
    while [[ $# -gt 0 ]]; do
        case $1 in
            --upload-package=*)
                uploadPackage="${1#*=}"
                shift
                ;;
            --upload-package)
                uploadPackage="$2"
                shift 2
                ;;
            --build-number=*)
                appBuildNumber="${1#*=}"
                shift
                ;;
            --build-number)
                appBuildNumber="$2"
                shift 2
                ;;
            --update-text=*)
                updateText="${1#*=}"
                shift
                ;;
            --update-text)
                updateText="$2"
                shift 2
                ;;
            --notify-feishu=*)
                notifyFeishu="${1#*=}"
                shift
                ;;
            --notify-feishu)
                notifyFeishu="$2"
                shift 2
                ;;
            --help|-h)
                echo "使用方法:"
                echo "  ./archive_app.sh [--upload-package=true/false] [--build-number=N] [--update-text=说明] [--notify-feishu=true/false]"
                exit 0
                ;;
            *)
                echo "未知参数: $1"
                exit 1
                ;;
        esac
    done
    
    if [ ! -z "$UPLOAD_PACKAGE" ]; then
        uploadPackage="$UPLOAD_PACKAGE"
    fi
    # 环境变量 UPDATE_TEXT 可覆盖打包说明
    if [ ! -z "$UPDATE_TEXT" ]; then
        updateText="$UPDATE_TEXT"
    fi
    # 环境变量 NOTIFY_FEISHU 可覆盖是否通知飞书
    if [ ! -z "$NOTIFY_FEISHU" ]; then
        notifyFeishu="$NOTIFY_FEISHU"
    fi
    # 环境变量 BUILD_NUMBER 可覆盖 build 号
    if [ ! -z "$BUILD_NUMBER" ]; then
        appBuildNumber="$BUILD_NUMBER"
    fi
}

# 更新说明默认值（parseArguments 可通过 --update-text 或 UPDATE_TEXT 覆盖）
updateText="\
\t1. 3.5.2 T2第二轮提测包，修复可用空间不足问题 \
"

# 解析参数
parseArguments "$@"

# 若未通过参数/环境变量指定 build 号，则从持久化文件自增（默认为 ~/.lidar-app-ios-build-number）
# 与 auto_build 共用同一文件，无需 git 提交即可持续递增
if [ -z "${BUILD_NUMBER:-}" ] && { [ -z "${appBuildNumber:-}" ] || [ "${appBuildNumber}" = "1" ]; }; then
  IOS_BUILD_FILE="${IOS_BUILD_FILE:-${HOME}/.lidar-app-ios-build-number}"
  if [ -f "$IOS_BUILD_FILE" ]; then
    LAST_NUM=$(cat "$IOS_BUILD_FILE")
    [[ "$LAST_NUM" =~ ^[0-9]+$ ]] || LAST_NUM=0
    appBuildNumber=$((LAST_NUM + 1))
  else
    appBuildNumber=1
  fi
  IOS_BUILD_DIR=$(dirname "$IOS_BUILD_FILE")
  if mkdir -p "$IOS_BUILD_DIR" 2>/dev/null && echo "$appBuildNumber" > "$IOS_BUILD_FILE" 2>/dev/null; then
    :
  else
    echo "警告: 无法写入 build 号文件 $IOS_BUILD_FILE，将继续使用 build号: $appBuildNumber"
  fi
fi

# 是否上传包 (true/false)、是否通知飞书
echo "上传包设置: $uploadPackage";
echo "通知飞书: $notifyFeishu";
echo "build号: $appBuildNumber";
echo "更新说明: ${updateText:0:50}..."
# -------------------------------- #

# 蒲公英app_key 账户: rongnian.wang@fjdynamics.com 密码：15209246616Rn
pgy_app_key="a89e8548af00af9642e9e1d3dc9009dc"
# 飞书webhook 
feishu_webhook_url="https://open.feishu.cn/open-apis/bot/v2/hook/9a6c9c08-1927-4c0c-8930-b63a95f6b91d"
# 当前时间
nowDate=`date +"%Y-%m-%d %H:%M:%S"`
# 汇总消息
echo "\n=================================================="
pgyMsg="配置: 1.环境: ${envName} | 2.版本号: ${appVersion} | 3.build号: ${appBuildNumber} | 4.打包时间: ${nowDate} |  5.更新说明: ${updateText}"
feishuMsg="配置:\n 1.环境: ${envName}\n 2.版本号: ${appVersion}\n 3.build号: ${appBuildNumber} \n 4.打包时间: ${nowDate}\n 5.更新说明: \n${updateText}"
echo ${feishuMsg}·
echo "\n=================================================="

# 打包失败时推送消息到飞书
emitFailMsg(){
    curl -X POST -H "Content-Type: application/json" \
	-d "{\"msg_type\":\"post\",\"content\":{\"post\":{\"zh_cn\":{\"title\":\"🚒打包失败通知🚨\",\"content\":[[{\"tag\":\"text\",\"un_escape\":true,\"text\":\"失败原因: ${1}\n${feishuMsg}\"}]]}}}}" \
 $feishu_webhook_url
}
emitSuccessMsg(){
    curl -X POST -H "Content-Type: application/json" \
	-d "{\"msg_type\":\"post\",\"content\":{\"post\":{\"zh_cn\":{\"title\":\"🎉上传成功通知🎊\",\"content\":[[{\"tag\":\"text\",\"un_escape\":true,\"text\":\"${1}\n${feishuMsg}\"}]]}}}}" \
 $feishu_webhook_url
}

# resetData(){
#     # 重置git文件
#     cd ${projectPath}
#     echo "\n==== 重置仓库信息 git reset ====\n"
#     git reset --hard
# }

# 上传iOS包到蒲公英
uploadIpaToPGY() {
  packagePath="${curDir}/build/ios/ipa/fjd.ipa";
  # 上传ipa
  uploadRes=`curl -F "file=@${packagePath}" \
  -F "_api_key=${pgy_app_key}" \
  -F "buildUpdateDescription=${pgyMsg}" \
  -F "buildType=ipa" \
  --connect-timeout 10 -m 180 --retry-delay 1 --retry 3 \
  https://www.pgyer.com/apiv2/app/upload`
  if [[ "${uploadRes: 0: 17}" =~ "\"code\":0" ]]; then
  
    echo "\n\n==== 上传iOS包成功! ====\n"
    if [[ "${notifyFeishu:-true}" == "true" ]]; then
      emitSuccessMsg "上传iOS包成功!\n蒲公英地址: https://www.pgyer.com/lidarscan"
    else
      echo "（已跳过飞书通知）"
    fi
  else

      echo "\n\n==== iOS包上传蒲公英失败! ====\n"
      # 重置数据
      # resetData
      # emitFailMsg "iOS包上传蒲公英失败!"
      exit 1
  fi

}

# 打包iOS
fvm flutter build ipa --release   \
--build-name $appVersion          \
--build-number $appBuildNumber    \
--export-options-plist="$curDir/ios/archiveConfig/ExportOptions_adhoc.plist" \
--dart-define=ENV=$envName

if [ ! $? -eq 0 ]; then
    echo "\n==== 打包iOS失败! ====\n"
    # emitFailMsg "打包iOS失败"
    # 重置数据
    # resetData
    exit 1
fi

# 上传包
if [ "$uploadPackage" = "true" ]; then
    echo "\n==== 开始上传包到蒲公英 ====\n"
    uploadIpaToPGY
else
    echo "\n==== 跳过上传包 ====\n"
fi

# emitSuccessMsg "上传iOS包成功!\n蒲公英地址: https://www.pgyer.com/lidarscan"

# 飞书发送富文本json:
# {
#   "msg_type": "post",
#   "content": {
#     "post": {
#       "zh_cn": {
#         "title": "XXX通知",
#         "content": [
#           [
#             {
#               "tag": "text",
#               "un_escape": true,
#               "text": "文本文本\n"
#             }
#           ]
#         ]
#       }
#     }
#   }
# }
