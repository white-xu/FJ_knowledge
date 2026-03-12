# 登录桥接 - 缓存路径与 ACache 初始化

## 1. 路径常量

| 常量 | 值 | 用途 |
|------|-----|------|
| `ExcavatorConstants.CACHE_SYSTEM_DIR` | `{外部存储}/FJ/DiggerV` | ACache system 缓存，LoginCache 使用 |
| `ExcavatorConstants.CACHE_BIG_DIR` | `{外部存储}/FJ/BigCacheV` | ACache 大文件缓存 |
| `ExcavatorConstants.CACHE_MMKV_DIR` | `{外部存储}/FJ/mmkv` | MMKV，SpUtil 等 |
| `ExcavatorConstants.CACHE_PRIVATE_DIR` | 隐私数据 | CustomerInfo 等敏感数据（PrivateCache） |

## 2. LoginCache 使用的存储

| 数据 | 存储方式 | Key |
|------|----------|-----|
| 登录状态、账号、UID、Authorization | ACache.system() | ACacheKey.IS_LOGGED_IN、USER_ACCOUNT、UID、AUTHORIZATION 等 |
| CustomerInfo | PrivateCache | ACacheKey.CUSTOMER_INFO |

**ACache.system()** 指向 `CACHE_SYSTEM_DIR`，即 `/FJ/DiggerV`。

## 3. 初始化顺序与一致性

### 挖机启动

1. `DiggerApp.attachBaseContext()` → `DiggerUtil.initCache(context)`
2. `ACache.initAppCacheDir(context.getCacheDir(), CACHE_SYSTEM_DIR, CACHE_BIG_DIR)`

### 平推启动（机型切换后）

1. 挖机 `initApp` 中创建 `grader App` 并调用 `mApp.onCreate(this)`
2. `grader App.initCache()` 被调用
3. **必须**使用与挖机相同的路径：`ACache.initAppCacheDir(..., CACHE_SYSTEM_DIR, CACHE_BIG_DIR)`

### 历史问题

- 此前平推使用 `DirectoryManager.getACacheDir()` 作为 system 路径，与挖机不同
- 切换机型后，平推重新 init ACache 覆盖了路径，LoginCache 从新路径读，读不到挖机写入的数据
- 修复：grader App 改为使用 `ExcavatorConstants.CACHE_SYSTEM_DIR`、`CACHE_BIG_DIR`

## 4. 修改 ACache 路径时的检查清单

- [ ] `DiggerUtil.initCache()` 是否同步修改
- [ ] `grader App.initCache()` 是否使用相同 system 路径
- [ ] 确认 LoginCache 所有读写均通过 `ACache.system()`，路径由 init 决定
