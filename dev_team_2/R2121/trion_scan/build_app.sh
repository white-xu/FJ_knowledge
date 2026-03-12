#!/bin/bash
# 蒲公英app_key 账户: rongnian.wang@fjdynamics.com 密码：15209246616Rn
pgy_app_key="a89e8548af00af9642e9e1d3dc9009dc"
# 当前目录
curDir=$(cd `dirname $0`; pwd);
# 确保 Eigen 库存在（从 conan 缓存复制，不纳入 git）
EIGEN_DIR="$curDir/fjdtrionmodel/thirdparty/eigen-3.4"
if [[ ! -d "$EIGEN_DIR/Eigen/src/plugins" ]]; then
  echo "==== Eigen 库不完整，正在从 conan 缓存复制 ===="
  # 查找 conan 缓存中的完整 Eigen
  CONAN_EIGEN=$(find ~/.conan2/p -name "Dense" -path "*/eigen*/include/eigen3/Eigen/*" 2>/dev/null | head -1 | xargs dirname 2>/dev/null)
  if [[ -n "$CONAN_EIGEN" && -d "$CONAN_EIGEN" ]]; then
    rm -rf "$EIGEN_DIR"
    mkdir -p "$EIGEN_DIR"
    cp -r "$CONAN_EIGEN" "$EIGEN_DIR/"
    echo "==== Eigen 库已从 $CONAN_EIGEN 复制完成 ===="
  else
    echo "==== 错误: 未找到 conan 缓存中的 Eigen 库，请先运行 conan install ===="
    exit 1
  fi
fi
# CMake 需要 EIGEN3_ROOT（若未设置），指向项目内的 eigen-3.4
if [[ -z "${EIGEN3_ROOT:-}" && -d "$EIGEN_DIR" ]]; then
  export EIGEN3_ROOT="$EIGEN_DIR"
fi
# 汇总消息
echo "=================================================="
env="prod"
testVersion="S1.T2_$env"
pgyMsg="v3.5.2_20260306_$testVersion"
# 环境变量 UPDATE_TEXT 可附加打包说明
if [ -n "${UPDATE_TEXT:-}" ]; then
    pgyMsg="${pgyMsg} | ${UPDATE_TEXT}"
fi
echo "${pgyMsg}"
echo "=================================================="

## 上传iOS包到蒲公英
#uploadIpaToPGY() {
#  packagePath="${curDir}/build/ios/ipa/fjd.ipa";
#  # 上传ipa
#  ./pgyer_upload.sh -k $pgy_app_key -d ${pgyMsg} $packagePath
#
#}
## 打包iOS
#flutter build ipa --release --dart-define=TESTVERSION=$testVersion --dart-define=ENV=$env \
#--export-options-plist="$curDir/ios/archiveConfig/ExportOptions_adhoc.plist"
#
#if [ ! $? -eq 0 ]; then
#    echo "\n==== 打包iOS失败! ====\n"
#    exit 1
#fi
#
## 上传包
#uploadIpaToPGY

#==========================================================================

# 上传Apk包到蒲公英
flavor="china"
uploadApkToPGY() {
  packagePath="${curDir}/build/app/outputs/flutter-apk/app-$flavor-release.apk";
  # 上传apk
  ./pgyer_upload.sh -k $pgy_app_key -d ${pgyMsg} $packagePath
}
# 打包安卓apk
# 本地命令行安装也需要加上flavor: flutter install -d device --flavor china
do_android_build() {
  fvm flutter build apk --release --flavor $flavor \
    --dart-define=TESTVERSION=$testVersion \
    --dart-define=ENV=$env \
    --dart-define=enableUmengProd=true \
    --dart-define=enableUmengSDK=true
}

ANDROID_BUILD_LOG=$(mktemp)
trap "rm -f '$ANDROID_BUILD_LOG'" EXIT

do_android_build 2>&1 | tee "$ANDROID_BUILD_LOG"
BUILD_EXIT=${PIPESTATUS[0]}

if [ "$BUILD_EXIT" -ne 0 ]; then
  # 检测是否为 AGP 版本导致的失败（requires X or higher / currently uses Y）
  if grep -q "requires Android Gradle plugin.*or higher" "$ANDROID_BUILD_LOG" \
     && grep -q "currently uses Android Gradle plugin" "$ANDROID_BUILD_LOG"; then
    echo ""
    echo "==== 检测到 AGP 版本不兼容，正在清理缓存并重试 ===="
    (cd android && ./gradlew --stop 2>/dev/null) || true
    fvm flutter clean
    fvm flutter pub get
    echo "==== 重新构建 ===="
    if ! do_android_build; then
      echo "\n==== 打包安卓失败! ====\n"
      exit 1
    fi
  else
    echo "\n==== 打包安卓失败! ====\n"
    exit 1
  fi
fi

# 上传包
uploadApkToPGY