# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

FJD Trion Scan — a Flutter/Dart mobile app (iOS + Android) for LiDAR scanning with an external C++ native library (`fjdtrionmodel`) for 3D point cloud processing.

Flutter version is managed via FVM (`.fvmrc` pins to v3.38.6). Always prefix Flutter commands with `fvm`.

## Common Commands

```bash
# Run on device (Android requires physical device + china flavor)
fvm flutter run --flavor china

# Build Android APK
fvm flutter build apk --release --flavor china --dart-define=TESTVERSION=S1.T1_prod --dart-define=ENV=prod
# Or use the build script:
./build_app.sh

# Run tests
fvm flutter test

# Run a single test file
fvm flutter test test/path/to/test_file.dart

# Code generation (JSON serializable, etc.)
dart run build_runner build --delete-conflicting-outputs

# Regenerate Pigeon platform channel bindings
dart run pigeon --input pigeons/<file>.dart

# Format code
./format_code.sh
```

**Environment variables** used at build time:
- `ENV`: `dev` or `prod`
- `TESTVERSION`: e.g. `S1.T1_prod`

Check `lib/utils/init/init.dart` for `EnvConfig.env` — if not injected externally, set it there before running locally.

## Architecture

**State management:** Provider with `ChangeNotifier` ViewModels (in `lib/provider/` and `lib/phone_scanner/providers/`). All app-level providers are registered in `lib/app.dart` via `MultiProvider`.

**Key layers:**
- `lib/screens/` — top-level screens/pages
- `lib/phone_scanner/` — main scanning feature module (largest feature area)
- `lib/provider/` — global ChangeNotifier ViewModels (BLE, WiFi, network, user, location, etc.)
- `lib/services/` — remote API calls, firmware updates, WiFi checks
- `lib/model/` — data models
- `lib/utils/` — HTTP client (Dio-based), logging (XLog/MARS), storage, BLE helpers, system APIs
- `lib/native/` — Pigeon-generated platform channel code (do not edit manually)
- `lib/generated/` — generated l10n code (do not edit manually)
- `lib/config/` — constants, environment config, locale list
- `lib/route/` — named routes and navigation controller
- `fjdtrionmodel/` — C++ native library built with CMake + Conan (PCL, OpenCV, Eigen, Ceres, Sophus)

**Platform channel pattern:** Pigeon definitions live in `pigeons/`. After editing a pigeon file, regenerate with `dart run pigeon --input pigeons/<file>.dart`. The generated `.g.dart` in `lib/native/` and corresponding iOS (`ios/Runner/Pigeons/`) and Android files must all be regenerated together.

**Android AP-mode network switching:** When in AP mode, the phone uses cellular for internet but local (scanner) network for scan requests. Before any internet request in AP mode, switch to 4G via the native `use_4g_network_api` channel; unbind after the request completes. WebView handles this at the page transition boundary.

## Important Notes

- **Android requires a physical device** for development (no emulator). Run with `--flavor china`.
- `lib/native/**` and `lib/generated/**` and `**/*.g.dart` are excluded from lint analysis (`analysis_options.yaml`).
- The `versionCode` in `pubspec.yaml` must stay at 20 or higher (a historical APK at 1.6.0 shipped with versionCode=20, so lower values break OTA upgrades).
- **TSC debug menu:** In Settings, tap "FJD Trion Scan" 5 times, enter passcode `2468`.
- New locales added to the app must also be added to `supportedLanguages` in `lib/provider/change_language.dart`. Languages not yet supported by the web backend should display as English (requires manual maintenance).
- Android signing requires `android/lidar.jks` — create or obtain this file if it's missing.
- **Localization (l10n):** 编辑 `lib/l10n/intl_*.arb` 文件添加或修改文案即可，**不要**运行 `gen-l10n` 或 `intl_utils:generate`，代码生成由 IDE 插件 (flutter_intl) 自动完成。
