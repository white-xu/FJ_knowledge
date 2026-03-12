#!/bin/bash
set -euo pipefail

export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# ============================================================
# auto_build.sh — 自动化隔离打包脚本
#
# 用法:
#   ./auto_build.sh <branch> [release|debug] [--build-ios] [--build-android]
#
#   ./auto_build.sh feature_3.5.2              # 指定分支，release 模式，iOS+Android 都构建
#   ./auto_build.sh feature_3.5.2 release      # 同上
#   ./auto_build.sh feature_3.5.2 release --build-ios --build-android  # 显式指定平台
#   ./auto_build.sh 3.5.2 release --build-ios  # 仅构建 iOS
#
# release: ENV=prod, flutter --release, enableUmengProd=true
# debug:   ENV=dev,  flutter --debug,  enableUmengProd=false
# enableUmengSDK 固定 true
#
# 隔离机制: 使用 git worktree，构建目录在项目同级目录
#   ../lidar-app-autobuild-<branch>-release  或  ../lidar-app-autobuild-<branch>-debug
# 不影响当前工作区的任何文件
# ============================================================

# ---------- 参数解析 ----------
# 支持: ./auto_build.sh <branch> [release|debug] [--build-ios] [--build-android] [--upload-package=true|false] [--notify-feishu=true|false] [--update-text=xxx] [--skip-algorithm] [--skip-android-algorithm]
# --skip-algorithm: 复用已有 worktree，跳过 iOS 算法编译（步骤5、6），仅当算法未改动时使用
# --skip-android-algorithm: 跳过 Android 算法编译（build_for_android_armv8.sh），仅当 conanoutput_android 和 jniLibs 已存在时使用
BUILD_IOS=false
BUILD_ANDROID=false
UPLOAD_PACKAGE="true"
UPDATE_TEXT="${UPDATE_TEXT:-}"
NOTIFY_FEISHU="${NOTIFY_FEISHU:-true}"
SKIP_ALGORITHM=false
SKIP_ANDROID_ALGORITHM=false
EXTRA_ARGS=()
for arg in "$@"; do
    case "$arg" in
        --build-ios)   BUILD_IOS=true ;;
        --build-android) BUILD_ANDROID=true ;;
        --upload-package=*) UPLOAD_PACKAGE="${arg#*=}" ;;
        --notify-feishu=*) NOTIFY_FEISHU="${arg#*=}" ;;
        --update-text=*) UPDATE_TEXT="${arg#*=}" ;;
        --skip-algorithm) SKIP_ALGORITHM=true ;;
        --skip-android-algorithm) SKIP_ANDROID_ALGORITHM=true ;;
        *) EXTRA_ARGS+=("$arg") ;;
    esac
done
# 打包说明、飞书通知需导出，供 archive_app 使用
export UPDATE_TEXT
export NOTIFY_FEISHU

# 若未指定任何平台，则默认两者都构建
if [[ "$BUILD_IOS" == "false" && "$BUILD_ANDROID" == "false" ]]; then
    BUILD_IOS=true
    BUILD_ANDROID=true
fi

if [[ ${#EXTRA_ARGS[@]} -lt 1 ]]; then
    echo "用法: ./auto_build.sh <branch_keyword> [debug|release] [--build-ios] [--build-android] [--upload-package=true|false]"
    echo "示例: ./auto_build.sh 3.5.2 release"
    echo "      ./auto_build.sh feature_3.5.2 release --build-ios --build-android"
    echo "      ./auto_build.sh 3.5.2 release --upload-package=false  # 只打包不上传蒲公英"
    echo "      ./auto_build.sh 3.5.2 release --skip-algorithm  # 跳过 iOS 算法编译，加快速度"
    echo "      ./auto_build.sh 3.5.2 release --skip-android-algorithm  # 跳过 Android 算法编译（需已有 conanoutput_android 和 jniLibs）"
    exit 1
fi

BRANCH_KEYWORD="${EXTRA_ARGS[0]}"
BUILD_MODE="${EXTRA_ARGS[1]:-release}"

# ---------- 分支匹配 ----------
# 输入 3.5 时匹配 3.5 或 3.5.0，不匹配 3.5.2
resolve_branch() {
    local keyword="$1"
    local branches
    branches=$(git branch -r | grep -v '\->' | sed 's|.*origin/||')
    local kw_escaped="${keyword//./\\.}"
    local match_versions
    if [[ "$keyword" =~ ^[0-9]+\.[0-9]+$ ]]; then
        # 3.5 -> 匹配 3.5 或 3.5.0
        match_versions="(${kw_escaped}|${kw_escaped}\\.0)"
    elif [[ "$keyword" =~ ^[0-9]+\.[0-9]+\.0$ ]]; then
        # 3.5.0 -> 匹配 3.5 或 3.5.0
        local base="${keyword%.0}"
        local base_escaped="${base//./\\.}"
        match_versions="(${base_escaped}|${base_escaped}\\.0)"
    else
        # 3.5.2 等 -> 精确匹配
        match_versions="${kw_escaped}"
    fi
    # 分支名等于该版本，或以 _版本、/版本 结尾
    local pattern="(^|[_/])${match_versions}$"
    echo "$branches" | grep -E "$pattern" | head -1
}

BRANCH="$(resolve_branch "$BRANCH_KEYWORD")"

if [[ -z "$BRANCH" ]]; then
    echo "本地未找到包含 '$BRANCH_KEYWORD' 的分支，正在 fetch origin..."
    git fetch origin
    BRANCH="$(resolve_branch "$BRANCH_KEYWORD")"
fi

if [[ -z "$BRANCH" ]]; then
    echo "❌ 没有这样的分支名，请确认分支名称！"
    exit 1
fi

echo "✅ 匹配到分支: $BRANCH"

if [[ "$BUILD_MODE" != "release" && "$BUILD_MODE" != "debug" ]]; then
    echo "❌ 无效的构建模式: '$BUILD_MODE'，请使用 'debug' 或 'release'"
    exit 1
fi

# ---------- 根据模式设置变量 ----------
if [[ "$BUILD_MODE" == "release" ]]; then
    ENV_VALUE="prod"
    FLUTTER_BUILD_FLAG="--release"
    ENABLE_UMENG_PROD="true"
else
    ENV_VALUE="dev"
    FLUTTER_BUILD_FLAG="--debug"
    ENABLE_UMENG_PROD="false"
fi
ENABLE_UMENG_SDK="true"

# ---------- 路径配置 ----------
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# 分支名中的 / 替换为 - 避免目录名非法
BRANCH_SLUG="${BRANCH//\//-}"
WORKTREE_DIR="${SCRIPT_DIR}/../lidar-app-autobuild-${BRANCH_SLUG}-${BUILD_MODE}"

# ---------- 打印配置 ----------
echo ""
echo "=================================================="
echo "  自动打包配置"
echo "  构建模式        : $BUILD_MODE"
echo "  分支            : $BRANCH"
echo "  ENV             : $ENV_VALUE"
echo "  Flutter 构建    : $FLUTTER_BUILD_FLAG"
echo "  enableUmengProd : $ENABLE_UMENG_PROD"
echo "  enableUmengSDK  : $ENABLE_UMENG_SDK"
echo "  Worktree 目录   : $WORKTREE_DIR"
echo "  构建 iOS        : $BUILD_IOS"
echo "  构建 Android    : $BUILD_ANDROID"
echo "  上传蒲公英      : $UPLOAD_PACKAGE"
echo "  跳过 iOS 算法    : $SKIP_ALGORITHM"
echo "  跳过 Android 算法: $SKIP_ANDROID_ALGORITHM"
echo "=================================================="
echo ""

# ---------- 拉取最新代码 ----------
echo "==== [1/8] 拉取 origin/$BRANCH 最新代码 ===="
cd "$SCRIPT_DIR"
git fetch origin "$BRANCH"
echo "fetch 完成"

# ---------- 创建/重建 worktree ----------
echo ""
echo "==== [2/8] 准备隔离构建环境 (git worktree) ===="
if [[ "$SKIP_ALGORITHM" == "true" && -d "$WORKTREE_DIR" ]]; then
    echo "跳过算法模式：复用已有 worktree，拉取最新代码..."
    cd "$WORKTREE_DIR"
    git fetch origin "$BRANCH"
    git reset --hard "origin/$BRANCH"
    # 不执行 git clean，保留 modelXcodeBuild 等构建产物
    echo "Worktree 已更新"
else
    if [[ "$SKIP_ALGORITHM" == "true" ]]; then
        echo "跳过算法模式：worktree 不存在，将创建并执行完整构建（首次或切换分支后需完整构建一次）"
    fi
    if [ -d "$WORKTREE_DIR" ]; then
        echo "发现已有 worktree，先移除..."
        git worktree remove --force "$WORKTREE_DIR" 2>/dev/null || rm -rf "$WORKTREE_DIR"
    fi
    git worktree add "$WORKTREE_DIR" "origin/$BRANCH"
    echo "Worktree 已创建: $WORKTREE_DIR"
fi

# ---------- 进入 worktree ----------
cd "$WORKTREE_DIR"

# ---------- 校验并修正子脚本 env 配置 ----------
echo ""
echo "==== [3/8] 校验并修正子脚本 env 配置 ===="

# 使用 Python 进行文件补丁（macOS 自带 Python3，处理多行替换更可靠）
# 注意：<<'PYEOF' 单引号防止 bash 展开 heredoc 内的反引号/变量
# 相关 bash 变量通过 export 传入 Python os.environ
export ENV_VALUE FLUTTER_BUILD_FLAG ENABLE_UMENG_PROD ENABLE_UMENG_SDK

python3 - <<'PYEOF'
import re, sys, os

env_value    = os.environ['ENV_VALUE']
flutter_flag = os.environ['FLUTTER_BUILD_FLAG']
umeng_prod   = os.environ['ENABLE_UMENG_PROD']
umeng_sdk    = os.environ['ENABLE_UMENG_SDK']

def patch_and_verify(filepath, env_var_name):
    with open(filepath, 'r') as f:
        content = f.read()

    changed = []

    # 1. 修正 env 变量
    new_env_line = f'{env_var_name}="{env_value}"'
    updated = re.sub(rf'{env_var_name}="[^"]*"', new_env_line, content)
    if updated != content:
        changed.append(f'env 已修正 -> {env_value}')
        content = updated
    else:
        print(f'{filepath}: env ({env_var_name}) 已正确 ({env_value})')

    # 校验 env 是否确实正确
    if f'{env_var_name}="{env_value}"' not in content:
        print(f'ERROR: {filepath} 中 {env_var_name} 修正失败', file=sys.stderr)
        sys.exit(1)

    # 2. 统一加 fvm 前缀，并修正 --release/--debug
    other_flag = '--debug' if flutter_flag == '--release' else '--release'
    # 先把所有 `flutter build` 统一替换为 `fvm flutter build`（幂等）
    updated = re.sub(r'(?<!fvm )flutter build (?:ipa|apk)', lambda m: 'fvm ' + m.group(0), content)
    if updated != content:
        changed.append('flutter build 已加 fvm 前缀')
        content = updated
    # 再修正 --release/--debug 标志
    updated = re.sub(
        rf'(fvm flutter build (?:ipa|apk)) {re.escape(other_flag)}',
        rf'\1 {flutter_flag}',
        content
    )
    if updated != content:
        changed.append(f'flutter build 类型已修正 -> {flutter_flag}')
        content = updated
    else:
        print(f'{filepath}: flutter build 类型已正确 ({flutter_flag})')

    # 3. 注入/更新 umeng dart-define
    umeng_prod_define = f'--dart-define=enableUmengProd={umeng_prod}'
    umeng_sdk_define  = f'--dart-define=enableUmengSDK={umeng_sdk}'

    if 'enableUmengProd' in content:
        updated = re.sub(r'--dart-define=enableUmengProd=\S+', umeng_prod_define, content)
        updated = re.sub(r'--dart-define=enableUmengSDK=\S+', umeng_sdk_define, updated)
        if updated != content:
            changed.append(f'umeng dart-define 已更新 (enableUmengProd={umeng_prod})')
            content = updated
        else:
            print(f'{filepath}: umeng dart-define 已正确')
    else:
        # 首次注入：在 --dart-define=ENV=$<var> 行后追加续行
        env_define_pattern = rf'(--dart-define=ENV=\${env_var_name})(\s*)'
        replacement = (
            r'\1 \\\n'
            + f'--dart-define=enableUmengProd={umeng_prod} \\\\\n'
            + f'--dart-define=enableUmengSDK={umeng_sdk}'
            + r'\2'
        )
        updated = re.sub(env_define_pattern, replacement, content)
        if updated != content:
            changed.append(f'umeng dart-define 已注入 (enableUmengProd={umeng_prod})')
            content = updated
        else:
            print(f'WARNING: {filepath} 未找到 --dart-define=ENV= 行，umeng 注入跳过', file=sys.stderr)

    with open(filepath, 'w') as f:
        f.write(content)

    for msg in changed:
        print(f'{filepath}: {msg}')


patch_and_verify('archive_app.sh', 'envName')
patch_and_verify('build_app.sh',   'env')

# 注入 BUILD_NUMBER 环境变量支持（兼容 worktree 中旧版 archive_app 无 --build-number 参数）
archive_path = 'archive_app.sh'
with open(archive_path, 'r') as f:
    arc = f.read()
build_num_line = '[ -n "${BUILD_NUMBER:-}" ] && appBuildNumber="$BUILD_NUMBER"'
if build_num_line not in arc:
    arc = re.sub(
        r'(parseArguments "\$@")\n',
        r'\1\n' + build_num_line + '\n',
        arc,
        count=1
    )
    with open(archive_path, 'w') as f:
        f.write(arc)
    print(f'{archive_path}: 已注入 BUILD_NUMBER 环境变量支持')

# 确保 Android Gradle Plugin >= 8.9.1（满足 androidx 依赖要求）
agp_path = 'android/settings.gradle'
if os.path.isfile(agp_path):
    with open(agp_path, 'r') as f:
        agp_content = f.read()
    # 将 com.android.application 版本升级到 8.9.1（若低于此版本）
    agp_updated = re.sub(
        r'(id "com\.android\.application" version ")8\.\d+\.\d+(" apply false)',
        r'\g<1>8.9.1\g<2>',
        agp_content
    )
    if agp_updated != agp_content:
        with open(agp_path, 'w') as f:
            f.write(agp_updated)
        print(f'{agp_path}: AGP 已升级至 8.9.1')

print('子脚本配置校验完成')
PYEOF

echo ""
echo "==== [4/8] flutter clean & pub get ===="
fvm flutter clean
fvm flutter pub get

# ---------- 修复 flutter_facebook_auth 与 Xcode 16 的兼容性 ----------
# FBSDKLoginKit 18.x 二进制与 Xcode 16.x 不兼容（需 Xcode 26+）
# 将 podspec 中的版本约束降级为 17.x 以兼容当前 Xcode
FBAUTH_PODSPEC="ios/.symlinks/plugins/flutter_facebook_auth/ios/flutter_facebook_auth.podspec"
if [ -f "$FBAUTH_PODSPEC" ]; then
    if grep -q "FBSDKLoginKit.*18\." "$FBAUTH_PODSPEC"; then
        sed -i '' "s/s.dependency 'FBSDKLoginKit', .*/s.dependency 'FBSDKLoginKit', '~> 17.0'/" "$FBAUTH_PODSPEC"
        echo "flutter_facebook_auth podspec: FBSDKLoginKit 降级为 ~> 17.0（兼容 Xcode 16）"
    else
        echo "flutter_facebook_auth podspec: FBSDKLoginKit 版本无需修改"
    fi
fi

if [[ "$BUILD_IOS" == "true" ]]; then
# 算法编译：--skip-algorithm 且 modelXcodeBuild 已存在时可跳过
if [[ "$SKIP_ALGORITHM" == "true" && -d "modelXcodeBuild/fjdtrionmodel.xcodeproj" ]]; then
    echo ""
    echo "==== [5/8][6/8] 跳过算法编译（复用已有 modelXcodeBuild）===="
else
echo ""
echo "==== [5/8] 算法端构建：清理 & build_for_xcode.sh ===="
rm -rf modelXcodeBuild
cd fjdtrionmodel
./build_for_xcode.sh
cd ..

echo ""
echo "==== [6/8] Xcode 编译 fjdtrionmodel（ALL_BUILD / Release）===="
XCODE_PROJECT="modelXcodeBuild/fjdtrionmodel.xcodeproj"

# 优先使用 xcpretty 美化输出，不可用时回退到原始输出
if command -v xcpretty &>/dev/null; then
    set -o pipefail
    xcodebuild \
        -project  "$XCODE_PROJECT" \
        -scheme   "ALL_BUILD" \
        -configuration "Release" \
        -destination "generic/platform=iOS" \
        ONLY_ACTIVE_ARCH=NO \
        -jobs "$(sysctl -n hw.ncpu)" \
        | xcpretty
else
    xcodebuild \
        -project  "$XCODE_PROJECT" \
        -scheme   "ALL_BUILD" \
        -configuration "Release" \
        -destination "generic/platform=iOS" \
        ONLY_ACTIVE_ARCH=NO \
        -jobs "$(sysctl -n hw.ncpu)"
fi
echo "fjdtrionmodel 编译完成"
fi

echo ""
echo "==== [7/8] iOS pod install ===="
cd ios
pod install --repo-update
cd ..

echo ""
echo "==== [8a/8] iOS 打包（archive_app.sh）===="
# iOS build 号：使用持久化文件自增，不修改 pubspec（无需 git 提交）
# 文件位于 ~/.lidar-app-ios-build-number，与仓库无关，持续递增
IOS_BUILD_FILE="${HOME}/.lidar-app-ios-build-number"
if [[ -f "$IOS_BUILD_FILE" ]]; then
    LAST_NUM=$(cat "$IOS_BUILD_FILE")
    [[ "$LAST_NUM" =~ ^[0-9]+$ ]] || LAST_NUM=0
    IOS_BUILD_NUM=$((LAST_NUM + 1))
else
    IOS_BUILD_NUM=1
fi
echo "$IOS_BUILD_NUM" > "$IOS_BUILD_FILE"
echo "iOS build 号: $IOS_BUILD_NUM（下次将为 $((IOS_BUILD_NUM + 1))）"
export BUILD_NUMBER="$IOS_BUILD_NUM"
ARCHIVE_ARGS=(--upload-package="$UPLOAD_PACKAGE" --notify-feishu="$NOTIFY_FEISHU")
[ -n "$UPDATE_TEXT" ] && ARCHIVE_ARGS+=(--update-text="$UPDATE_TEXT")
./archive_app.sh "${ARCHIVE_ARGS[@]}"
fi

if [[ "$BUILD_ANDROID" == "true" ]]; then
# ---------- Android 算法编译（Conan + 原生库）----------
ANDROID_ALGO_SCRIPT="$WORKTREE_DIR/fjdtrionmodel/build_for_android_armv8.sh"
CONAN_OUTPUT="$WORKTREE_DIR/conanoutput_android/arm64-v8a/release"
JNILIBS_SO="$WORKTREE_DIR/android/app/src/main/jniLibs/arm64-v8a/libiphone_scan_wrapper.so"

if [[ "$SKIP_ANDROID_ALGORITHM" == "true" && -d "$CONAN_OUTPUT" && -f "$JNILIBS_SO" ]]; then
  echo ""
  echo "==== [8a-android/8] 跳过 Android 算法编译（复用已有 conanoutput_android 和 jniLibs）===="
else
  if [[ "$SKIP_ANDROID_ALGORITHM" == "true" ]]; then
    echo "跳过 Android 算法模式：conanoutput_android 或 jniLibs 不存在，将执行完整构建"
  fi
  echo ""
  echo "==== [8a-android/8] Android 算法编译（build_for_android_armv8.sh）===="
  if [[ ! -f "$ANDROID_ALGO_SCRIPT" ]]; then
    echo "❌ 找不到 $ANDROID_ALGO_SCRIPT"
    exit 1
  fi
  cd "$WORKTREE_DIR/fjdtrionmodel"
  ./build_for_android_armv8.sh
  cd "$WORKTREE_DIR"
  echo "Android 算法编译完成"
fi

echo ""
echo "==== [8b/8] Android 打包（build_app.sh）===="
# CMake 需要 EIGEN3_ROOT，指向 worktree 内的 eigen-3.4（fjdtrionmodel 原生依赖）
EIGEN3_PATH="$WORKTREE_DIR/fjdtrionmodel/thirdparty/eigen-3.4"
if [[ -d "$EIGEN3_PATH" ]]; then
  export EIGEN3_ROOT="$EIGEN3_PATH"
  echo "已设置 EIGEN3_ROOT=$EIGEN3_ROOT"
else
  echo "⚠ 未找到 eigen-3.4，CMake 可能需 Conan 或 EIGEN3_ROOT 环境变量"
fi
./build_app.sh
fi

# ---------- 完成 ----------
echo ""
echo "=================================================="
echo "  ✅ 打包完成！"
echo "  构建模式  : $BUILD_MODE"
echo "  ENV       : $ENV_VALUE"
echo "  Worktree  : $WORKTREE_DIR"
echo "  iOS IPA   : $WORKTREE_DIR/build/ios/ipa/fjd.ipa"
echo "  Android   : $WORKTREE_DIR/build/app/outputs/flutter-apk/"
echo "=================================================="
