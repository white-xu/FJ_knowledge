# ECW 在 Google / 非 Google 变体下的主 APP 关系说明

## 1. 目标

当前 ECW 改造的目标是：

- `google` flavor: ECW 以 DFM (`feature_ecw`) 方式提供
- 非 `google` flavor: ECW 直接打包进主 APP

当前仓库已经按这个目标完成了运行时分流，相关模块如下：

- `:app`
- `:core_ecw`
- `:feature_ecw`

## 2. 当前模块职责

### `:app`

主 APP，负责：

- ECW 入口 UI
- ECW 安装判断
- ECW 图层加载入口
- 根据 flavor 决定走 DFM 还是走主包直连

关键点：

- `app/build.gradle` 中仍然声明了 `dynamicFeatures = [":feature_ecw"]`
- 每个 flavor 通过 `BuildConfig.ECW_USE_DYNAMIC_FEATURE` 控制运行时分流

### `:core_ecw`

ECW 基础实现模块，负责：

- `ECWFileManager`
- `CoreEcwTileProvider`
- ECW 的 `jar`
- `libNCSEcwJNI.so`

这个模块是“真正的 ECW 实现承载体”。

### `:feature_ecw`

ECW DFM 外壳模块，当前负责：

- 只在 `google` flavor 下提供 `EcwTileProviderImpl`
- `google` flavor 下依赖 `:core_ecw`
- 对非 `google` flavor 不再承载 ECW 实现和 native

## 3. 变体配置关系

### `app`

`app/build.gradle` 中：

- `google`:
  - `ECW_USE_DYNAMIC_FEATURE = true`
- `trion / navmopo / sma / smart / hiroCam`:
  - `ECW_USE_DYNAMIC_FEATURE = false`
  - 直接 `xxxImplementation project(':core_ecw')`

### `feature_ecw`

`feature_ecw/build.gradle` 中：

- `googleImplementation project(':core_ecw')`
- `main` 的 `jniLibs` 已关闭

这意味着：

- `google` 的 ECW 实现来自 `feature_ecw -> core_ecw`
- 非 `google` 的 ECW 实现来自 `app -> core_ecw`

## 4. Google 变体关系

### 4.1 打包关系

`google` 变体下：

- 主 APP 不直接依赖 `:core_ecw`
- `feature_ecw` 依赖 `:core_ecw`
- `ECWFileManager`、`CoreEcwTileProvider`、ECW `jar/so` 都随 `feature_ecw` 进入 DFM

结构图：

```mermaid
flowchart LR
    A[:app google] --> B[:feature_ecw]
    B --> C[:core_ecw]
    C --> D[ECWFileManager]
    C --> E[CoreEcwTileProvider]
    C --> F[ecwjp2 jars]
    C --> G[libNCSEcwJNI.so]
```

### 4.2 安装关系

`google` 变体下：

- `EcwDynamicFeatureInstaller.isInstalled()` 真实检查 DFM 是否已安装
- `EcwDynamicFeatureInstaller.ensureInstalled()` 会调用 Play Core 的 `SplitInstallManager`
- 首次使用 ECW 时，需要先安装 `feature_ecw`

安装流程图：

```mermaid
sequenceDiagram
    participant UI as ECW入口
    participant APP as :app
    participant INSTALL as EcwDynamicFeatureInstaller
    participant DFM as feature_ecw

    UI->>APP: 进入ECW功能
    APP->>INSTALL: isInstalled()
    INSTALL-->>APP: false
    APP->>INSTALL: ensureInstalled()
    INSTALL->>DFM: SplitInstallManager.startInstall()
    DFM-->>INSTALL: 安装完成
    INSTALL-->>APP: onSuccess()
    APP->>DFM: 继续加载ECW实现
```

### 4.3 调用关系

`google` 变体下：

- `EcwFeatureBridge.usesDynamicFeature() == true`
- `EcwFeatureBridge.open()` 反射加载：
  - `com.fj.handgis.feature.ecw.EcwTileProviderImpl`
- `EcwTileProviderImpl` 再调用 `core_ecw` 里的 `CoreEcwTileProvider`

调用链：

```text
:app
  -> EcwFeatureBridge.open()
  -> feature_ecw.EcwTileProviderImpl
  -> core_ecw.CoreEcwTileProvider
  -> core_ecw.ECWFileManager
  -> libNCSEcwJNI.so
```

## 5. 非 Google 变体关系

### 5.1 打包关系

非 `google` 变体下：

- 主 APP 直接依赖 `:core_ecw`
- `ECWFileManager`、`CoreEcwTileProvider`、ECW `jar/so` 直接进入主 APP
- `feature_ecw` 不再承载 ECW 实现类，也不再承载有效 native 输入

结构图：

```mermaid
flowchart LR
    A[:app non-google] --> B[:core_ecw]
    B --> C[ECWFileManager]
    B --> D[CoreEcwTileProvider]
    B --> E[ecwjp2 jars]
    B --> F[libNCSEcwJNI.so]
```

### 5.2 安装关系

非 `google` 变体下：

- `EcwDynamicFeatureInstaller.isInstalled()` 直接退化为检查主包里的直连实现是否可用
- `EcwDynamicFeatureInstaller.ensureInstalled()` 直接回调成功
- 不需要下载、安装 DFM

安装流程图：

```mermaid
sequenceDiagram
    participant UI as ECW入口
    participant APP as :app
    participant INSTALL as EcwDynamicFeatureInstaller
    participant CORE as :core_ecw

    UI->>APP: 进入ECW功能
    APP->>INSTALL: isInstalled()
    INSTALL-->>APP: true
    APP->>CORE: 直接打开ECW实现
```

### 5.3 调用关系

非 `google` 变体下：

- `EcwFeatureBridge.usesDynamicFeature() == false`
- `EcwFeatureBridge.open()` 走 `openDirect()`
- `openDirect()` 反射加载：
  - `com.fj.handgis.core.ecw.CoreEcwTileProvider`
- 再由 `CoreEcwTileProvider` 调用 `ECWFileManager`

调用链：

```text
:app
  -> EcwFeatureBridge.open()
  -> EcwFeatureBridge.openDirect()
  -> core_ecw.CoreEcwTileProvider
  -> core_ecw.ECWFileManager
  -> libNCSEcwJNI.so
```

## 6. UI 入口与运行时分流

当前 `:app` 中的两个主要 ECW 入口：

- `AddWmsServiceFragment`
- `ArcgisMapBaseViewModel`

它们统一只依赖：

- `EcwDynamicFeatureInstaller`
- `EcwFeatureBridge`
- `EcwTileProvider`
- `EcwRasterLayer`

也就是说，UI 层不直接关心当前是：

- DFM 动态安装
- 还是主包直连

运行时由 `BuildConfig.ECW_USE_DYNAMIC_FEATURE` 决定。

## 7. 差异对比表

| 项目 | google | 非 google |
|---|---|---|
| ECW 交付方式 | DFM | 主包直连 |
| 主 APP 是否直接依赖 `:core_ecw` | 否 | 是 |
| `feature_ecw` 是否承载实现 | 是 | 否 |
| 是否需要安装步骤 | 是 | 否 |
| `EcwDynamicFeatureInstaller.ensureInstalled()` | 真实安装 DFM | 直接成功 |
| `EcwFeatureBridge.open()` | 反射 `feature_ecw` 实现 | 反射 `core_ecw` 实现 |
| native so 实际承载位置 | `feature_ecw -> core_ecw` | `app -> core_ecw` |

## 8. 需要特别说明的事实

当前实现里，`app/build.gradle` 仍然全局声明了：

```gradle
dynamicFeatures = [":feature_ecw"]
```

所以从 Gradle 结构上看：

- `feature_ecw` 仍然属于应用的 dynamic feature 集合

但从 ECW 真实实现关系看：

- `google` 由 `feature_ecw` 真正承载 ECW 功能
- 非 `google` 则已经切到主 APP 直连 `:core_ecw`

因此当前可以把非 `google` 理解为：

- “ECW 功能已经直接打到主 APP”
- “`feature_ecw` 在非 google 下只剩一个轻壳，仍然参与构建图，但不再承载核心 ECW 实现”

## 9. 当前结论

当前仓库状态可以概括为：

### `google`

- 主 APP 通过 DFM 使用 ECW
- `feature_ecw` 是真正的 ECW 交付模块
- `core_ecw` 是 `feature_ecw` 的实现底座

### 非 `google`

- 主 APP 直接依赖 `core_ecw`
- 不需要 DFM 安装流程
- ECW 已经作为主包能力使用

这就是当前“主 APP 与 ECW”在两类变体下的直接关系。
