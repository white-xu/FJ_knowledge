---
name: dc-app-develop
description: Guides Android native development for the arklink Digital Construction app. Use when editing or adding Java code in fjdrobot-arklink (android/), working on product matrix (产品矩阵), machine types (挖掘机/推土机/平地机/除雪机), calibration, RTK, coordinate conversion (CoordHelper 桥接), or arklink/DC features. Java only, no Kotlin. When developing features, follow plan-first-then-execute workflow: scan and analyze all modification points, generate a detailed modification plan document, wait for user confirmation, then execute.
---

# DC App (arklink) Android 开发规范

本 Skill 适用于 **fjdrobot-arklink** 项目 **Android 原生**部分（Digital Construction / 数字化施工）。Agent 在该仓库内编写或修改 **Java** 代码（`android/`）时应遵循以下约定。**仅使用 Java，不使用 Kotlin。**

## 1. 技术栈

- **语言**：Java 17，不使用 Kotlin。
- **入口**：Application/MainActivity 在 `com.fjdynamics.arklink`。
- **构建与库**：Hilt、ViewBinding、DRouter + ARouter。日志统一用项目内 `Logger`（见下）。

## 2. 包结构与命名

### Android 包名

- 入口：`com.fjdynamics.arklink`
- 挖掘机/产品矩阵等：`com.fj.digger`（config、bean.machine、ui.activity、ui.adapter、net.http、tools）
- 施工业务：`com.fj.construction`（main、grader、dozer、common、core）
- GNSS：`com.fj.gnss`

子包约定：`config` 配置与 Prefs，`bean.machine` 机器/设备/型号枚举与实体，`ui.activity.xxx` 按业务分子包，`ui.adapter` 列表适配器，`net.http` 网络，`tools` 工具类。

### 类与文件命名

- Activity：继承 `BaseUnitActivity`（需单位切换时）或 `com.fj.construction.ui.base.BaseActivity`。命名：`XxxActivity`。
- ViewBinding：布局 `activity_xxx.xml` → `ActivityXxxBinding`；列表项 `item_xxx.xml` → `ItemXxxBinding`；片段布局 `layout_xxx.xml`。
- 资源：`res/layout/` 用 `activity_`、`item_`、`layout_` 前缀；`res/drawable/` 用语义前缀（如 `bg_`、`divider_`）；字符串 key 与业务相关时用前缀（如 `excavator_`）。

## 3. 领域与业务术语

- **产品矩阵**：三步设置——① 机器类型（AllMachineType）→ ② 设备（DeviceTypeXxx）→ ③ 定位源（AllModelType）。持久化：`ProductMatrixPrefs`；配置逻辑：`ProductMatrixConfig`（机器→设备数量、设备→可选定位源列表）。MainActivity 根据产品矩阵是否已设置决定跳转（如未设置走产品矩阵设置页）。
- **机器类型**：`AllMachineType` — 挖机 MACHINE_DIGGER(0)、平地机 MACHINE_GRADER(1)、推土机 MACHINE_DOZER(2)、除雪机 MACHINE_SNOW(3)。设备枚举：`DeviceTypeDigger`、`DeviceTypeGrader`、`DeviceTypeDozer`、`DeviceTypeSnow`。定位源：`AllModelType`（含 MODEL_GNSS_BLADE、MODEL_GNSS_CAB 等，推土机 DC100/DC100L 为双GNSS(blade)、双GNSS(cab)、IMU）。
- **ProductMatrixPrefs**：`isDigger()` 机器类型是否是挖机；`isGraderOrDozer()` 是否是平地机或推土机。`MachineInitializer.getMachineType()` 桥接：平推类型返回 `MachineType.MACHINE_TYPE_GRADER`/`MACHINE_TYPE_DOZER`，非平推返回 -1。
- **其他**：校准（Calibrate）、铲斗（Bucket）、RTK、设计文件（Design File）、ECU、基准点（Benchmark）等。写注释或字符串时保持中英文与项目一致。

### 3.5 坐标转换与 CoordHelper 桥接

- **挖机坐标系**：`com.fj.digger.ui.map.CoordHelper` 负责挖机坐标转换。挖机有**两套**坐标系——**A 系**（默认，WGS84+高斯+中央经线，用于计算）、**B 系**（客户设置，用于显示）；offset 属于 B 系。B 系接口：`latLng2XYZB`、`latLng2NEHB`、`neh2LatLonAltB`、`xyz2NEH`、`neh2XYZ2`、`setOffset`、`getOffset`、`reset` 等。
- **平推坐标系**：平推只有**一套**客户设置的坐标系，对应挖机 **B 系**。`com.fj.construction.core.helper.CoordHelper` 为平推坐标入口，内部**全部桥接**挖机 CoordHelper，不维护独立 offset，不重复实现 BLH↔NEH 等换算。
- **桥接原则**：  
  - **挖机侧**：只允许**新增**方法（如 `getOffset()`），**不得改动**原有方法实现，防止影响挖机现有业务。  
  - **平推侧**：通过 `com.fj.digger.ui.map.CoordHelper.getInstance()` 获取挖机单例，所有转换与 offset 统一走挖机 B 系；原实现注释保留（如 CsManager 等）。
- **平推桥接方法分类**：  
  - **实际做坐标转换**：如 `neh2LatLonAlt(double[])` → `digger.neh2LatLonAltB`，`latLngToXYZ` → `digger.latLng2XYZB` + `digger.xyz2NEH`，`latLngToXYZ2`/`latLngToNEH` → `digger.latLng2NEHB`，`xyz2NEH`/`neh2XYZ`（及 IPoint 重载）→ 挖机对应接口。  
  - **仅用挖机 offset、流程不变**：如 `xyzToLatLng` 仅用 `digger.getOffset()` 做偏移，再按 northEarth/eastEarth 处理，最后调用已桥接的 `neh2LatLonAlt`。  
  - **状态/工具委托**：`setOffset`、`getOffset`、`reset`、`mapPointTrans`、`catPoint` 直接委托挖机。  
  - **不单独改实现**：`xyzToGeoPoint`、`geoPointToXYZ` 通过已桥接的 `xyzToLatLng`、`latLngToXYZ` 完成，无需再写换算。
- 新增或修改坐标相关逻辑时：平推只改 construction 的 CoordHelper 的桥接调用；挖机仅可新增方法，不改原有实现。

### 3.6 跨模块设置桥接（以夜间模式为例）

当挖机与平推需要共用某项设置（如夜间模式、单位设置等）时，采用**单向同步**桥接模式：以挖机为主数据源，平推通过桥接读取并同步。

**典型场景**：夜间模式设置
- **挖机侧**：`DisplaySettings.isNightMode()`（boolean），存储于 `AppDataBase`
- **平推侧**：`DisplaySettings.getBackgroundMode()`（int：DEFAULT=0, NIGHT_LEVEL_1/2/3=1/2/3），存储于 `DeviceProfileDatabase`

**桥接原则**：
1. **单向同步**：挖机 → 平推，平推不反向写入挖机
2. **以挖机为主**：设置入口统一跳转到挖机设置页面（`com.fj.digger.ui.activity.setting.XxxActivity`）
3. **实时通信**：挖机保存后通过 `EventBus` 发送变更事件（如 `NightModeChangeEvent`），平推 `MainActivity` 订阅并刷新 UI
4. **数据映射**：挖机 boolean → 平推 int（开启→NIGHT_LEVEL_2，关闭→DEFAULT）

**实现步骤**：
1. **挖机设置页保存时同步平推**：
```java
// 在挖机 NightModeActivity 确认保存逻辑中
GraderDataManager.getInstance().getDeviceProfile().getDisplaySettings()
    .setBackgroundMode(isChecked ? NightMode.NIGHT_LEVEL_2 : NightMode.DEFAULT);
GraderDataManager.getInstance().saveDeviceProfile();
EventBus.getDefault().post(new NightModeChangeEvent());
```
2. **平推主界面订阅事件并刷新**：
```java
// 在 MainActivity 中
@Subscribe(threadMode = ThreadMode.MAIN)
public void onNightModeChangeEvent(NightModeChangeEvent event) {
    onNightModeChange(); // 刷新各 Fragment 的夜间模式显示
}
```
3. **平推设置入口改为跳转到挖机**：
```java
// SettingNewActivity、MoreSettings3DDialog 等入口
new SettingNewTab(R.drawable.icon_main_set_night_mode, 
    getString(R.string.main_title_night_mode), 
    com.fj.digger.ui.activity.setting.NightModeActivity.class)
```

**数据与通信流**：
```
挖机NightModeActivity → 保存(AppDataBase)
                    → 同步(GraderDataManager.saveDeviceProfile) → DeviceProfileDatabase
                    → EventBus(NightModeChangeEvent) → 平推MainActivity订阅 → 刷新各Fragment
```

**注意**：因挖机与平推使用不同数据库（AppDataBase vs DeviceProfileDatabase），桥接必须在挖机保存逻辑中显式调用 `GraderDataManager.saveDeviceProfile()` 写入平推数据库。

## 4. Android 代码约定

### 日志

- 使用项目内 `Logger`，不用 `android.util.Log`。格式：`Logger.MAIN.d(TAG, "methodOrPhase", "message")` 或 `Logger.MAIN.e(TAG, "methodOrPhase", "errorMessage")`。云/网络相关可用 `Logger.CLOUD`。每个类定义 `private static final String TAG = "ClassNameTAG";`（或简短可区分即可）。

### Activity 与 Binding

- 使用 ViewBinding：`ActivityXxxBinding.inflate(getLayoutInflater())`，在 `onCreate` 中 `setContentView(binding.getRoot())`。底部操作栏若与 `BaseUnitActivity` 一致，使用布局中的 `ll_bottom`（上一步/下一步/确定）等约定。

### 依赖注入与路由

- **Hilt**：ViewModel 等使用 `@HiltViewModel` 与 `@Inject`；模块内按现有方式提供依赖。
- **DRouter**：模块/页面跳转，例如 `DRouter.build(ModuleConfig.XXX).start()`。新页面若需被 DRouter 打开，需在 DRouter 配置中注册。
- **ARouter**：路径在 `MainRouter` 等中定义，例如 `ARouter.getInstance().build(MainRouter.PATH_XXX).navigation()`。

### 配置与存储

- 轻量持久化用 `SharedPreferences`，封装在 `config` 包下（如 `ProductMatrixPrefs`）。key 命名集中、带前缀，避免冲突。

### arklink 入口与权限

- **MainActivity**（`com.fjdynamics.arklink.MainActivity`）：Flutter 入口，`launchExcavator` 时根据 `ProductMatrixPrefs.isSet()` 跳转 SplashActivity 或 ProductMatrixSetupActivity。
- **权限**：使用 **XXPermissions**（`com.hjq.permissions`），不用 AndPermission。`targetSdkVersion < 30` 时使用 `READ_EXTERNAL_STORAGE`、`WRITE_EXTERNAL_STORAGE`；`MANAGE_EXTERNAL_STORAGE` 要求 targetSdkVersion ≥ 30。
- 进入时在 `onCreate` 请求读写及运行权限；`launchExcavator` 时校验，未授权则申请，拒绝且「不再询问」时 `XXPermissions.startPermissionActivity` 引导至设置。

## 5. 国际化与资源

- **新增文案**：全部用中文，在默认 `res/values/strings.xml` **最下面**新增，**不要**在 `values-zh-rCN/strings.xml` 或其他地方添加。
- **复用优先**：若中文文案与已有 string 完全一致，必须复用已有 key，不额外新增。新增前先查 `res/values/strings.xml` 与 `res/values-zh-rCN/strings.xml`（按中文内容搜索），例如「设备配置」→`title_setting_work_set_device`、「机器类型」→`machine_type_3`、「设备类型」→`lab_device_type`、「未设置」→`excavator_un_set`。
- key 命名与现有风格一致（如业务前缀）。
- 常见复用：`previous_step`、`next_step`、`confirm`、`excavator_toast_coming_soon` 等，不重复定义相同中文。

## 6. UI 风格与约束

**通用原则**：列表/设置类页面行间距统一（如 12dp）、同一屏不重复展示两套相同内容、文案先查后增、带标题栏的用 BaseTitleBarActivity。参考 `RtkCalibrateActivity`、产品矩阵设置页与 `ElseActivity`，统一以下约定。

### 6.1 Activity 基类与布局

- **基类**：需单位切换或与现有设置/校准流程一致的页面，继承 `BaseUnitActivity`（`com.fj.digger.ui.activity.base.BaseUnitActivity`）。
- **生命周期**：使用 `initLayout()` 返回 ViewBinding 的 root、`useViewBinding() == true`、`onCreated()` 中做 initData/initView/initListener 等（与 RtkCalibrateActivity 一致）。
- **底部操作栏**：统一使用布局中的 **ll_bottom**，内含 `com.fj.digger.ui.widget.IconButton`：`btn_previous`（上一步）、`btn_next`（下一步/确定）。第一步可隐藏上一步，最后一步将按钮文案改为「确定」并复用 `R.string.confirm`。不要单独再写一套底部栏布局。

### 6.2 颜色与背景

- **文字颜色**（`res/values/colors.xml` 已定义）：  
  - 标题/正文：`mc_color_text_title` (#1A1A1A)  
  - 次级标题：`mc_color_text_title2` (#595959)  
  - 3 级标题：`mc_color_text_title3` (#999999)  
  - 提示文案：`mc_color_text_tip` (#cccccc)  
  标题、副标题、列表项等按层级使用以上颜色，不硬编码 `#222222` 等。
- **页面背景**：使用 `mc_color_background`。

### 6.3 提示与 Toast

- 统一使用项目内 **MyToast**（`com.fj.construction.ui.toast.MyToast`），如 `MyToast.error(resId)`、`MyToast.show(resId)`，不使用 `Toast.makeText(...)`。
- 「敬请期待」等提示使用已有 `excavator_toast_coming_soon`。

### 6.4 注释与日志

- 每个方法（尤其是业务入口、步骤切换、保存、校验）应有**中文注释**说明用途。
- 关键节点打日志：步骤切换、选择结果、保存前后、校验失败等，使用 `Logger.MAIN.d(TAG, "methodOrPhase", "message")`。

### 6.5 产品矩阵设置页（参考）

- **位置**：`com.fj.digger.ui.activity.machine.ProductMatrixSetupActivity`，布局 `activity_product_matrix_setup.xml`。
- **机器类型步骤（第一步）**：  
  - 横向滑动（如 `HorizontalScrollView`），内容区左右边距 **80dp**。  
  - 每个 tab（卡片）宽 **182dp**、高 **250dp**，tab 间距 **24dp**。  
  - 文字在最上方、水平居中，距顶部 **24dp**；机器图片 **158×158dp**，距文字 **21dp**、水平居中。  
  - 选中勾选图标 **30×30dp**，顶部居左（`layout_gravity="top|start"`）。  
  - 除雪机暂不可选，点击时 `MyToast.show(R.string.excavator_toast_coming_soon)`，不改变选中项。
- **设备列表（第二步）**：  
  - 列表项高度 **58dp**，文字 **20sp**、水平居中；选中态浅灰背景+细边框，未选中白色背景。  
  - 项与项之间仅用**分隔线**隔开，中间无额外间距（`DividerItemDecoration` + 1dp drawable）。  
  - RecyclerView 宽度 **360dp**、水平居中。  
  - **初次选择**：无默认选中项；**已保存**：进入时恢复选中。切换机器类型时清空设备/定位源选择。
- **定位源列表（第三步）**：  
  - 布局 `layout_product_matrix_step_model.xml`：左侧 **315×315dp** 示意图（单个 ImageView），右侧 **315dp** 宽列表，左右间距 **63dp**，整体水平居中。  
  - 选择列表项时左侧示意图随定位源切换。  
  - **初次选择**：无默认选中；**已保存**：进入时恢复选中。  
  - **未选定位源时**：左侧示意图默认显示当前设备下**第一个**定位源图标（`models.get(0)` 对应资源）。  
  - 适配器 `ProductMatrixSelectAdapter`：`selectedIndex=-1` 时无默认选中。
- **定位源示意图映射**（`getModelDiagramResId`）：  
  - 平地机：参考 `GraderMachineSettingActivity`（ic_location_gnss/lgnss/rgnss/ltps/rtps/none）。  
  - 推土机：双GNSS(blade)→`icon_dozer_gnss_blade`，双GNSS(cab)→`icon_dozer_gnss_cab`，IMU→`icon_dozer_imu`，V10a→`ic_dozer_location_gnss_none`。  
  - 挖机/除雪机：用 `ic_cali_digger`。
- **从设备配置页进入**：Intent 传 `EXTRA_INITIAL_STEP`（0=机器类型，1=设备，2=定位源）直接显示对应步骤；此时顶部标题左侧显示返回按钮（如 `ic_back_dark`），点击执行 `finish()` 关闭当前页。
- **第三步确定后**：先读取保存前的机器类型，再执行 `ProductMatrixPrefs.save(...)`；**仅当机器类型与保存前不同**时执行 `finishAll()` + `AppUtils.restartApplication()`，否则仅 `finish()`，不重启应用。

### 6.6 设置类列表页（设备配置等）

- **位置**：设置相关 Activity 放在 `com.fj.digger.ui.activity.setting` 下（如 `DeviceConfigActivity`）。
- **风格参考**：`ElseActivity`、`activity_else.xml`；带标题栏时继承 `BaseTitleBarActivity`，标题/右侧图标等与 ElseActivity 一致。
- **列表项**：左右边距 **80dp**，单行高度 **72dp**，背景 `bg_white_fill_r2`；左为标题（`mc_color_text_title`、20sp），右为当前值（`mc_color_text_title2`、20sp）+ 右箭头 `ic_right_icon`（20dp）；**行与行间距 12dp**。
- **数据**：展示类页面数据来自 `ProductMatrixPrefs` 等 config 包；未设置时展示文案复用 `excavator_un_set`（未设置）。
- **避免重复**：同一页不重复做「可点击行 + 下方表格」两套相同内容，只保留一套（如仅保留可点击行）。

## 7. 常用工作流

### 7.0 功能开发流程（先计划后执行）

当用户要求**开发一个功能**时，必须按以下两阶段执行，**不得跳过计划阶段直接改代码**。

#### 阶段一：扫描分析与生成修改计划

1. **扫描分析**：使用语义搜索、grep 等工具，全面扫描与功能相关的：
   - 修改点：需改动的现有类、方法、字段
   - 新增点：需新建的类、文件、资源
   - 设计点：架构决策、依赖关系、兼容性、回退策略

2. **补充修改计划**：按执行顺序整理，每个修改点包含：
   - 涉及类/文件
   - 改造内容
   - 依赖关系
   - 验收标准

3. **生成文档**：将修改计划写入 `.specstory/word/` 或项目约定的文档目录，文件命名如 `XXX改造计划.md`。文档需包含：
   - 背景与目标
   - 现状分析（可选）
   - 详细修改点清单（按阶段/顺序）
   - 执行顺序汇总
   - 风险与回退（如有）

4. **等待确认**：向用户呈现文档概要，明确询问「请确认修改计划，确认后我将按文档执行改造」。**在用户明确确认前，不执行任何代码修改**。

#### 阶段二：按文档执行改造

用户确认后：

1. 按文档中的执行顺序依次实施
2. 每完成一个阶段或关键修改点，可简要汇报进度
3. 改造完成后，对照文档验收标准自检

#### 适用场景

- 用户说「开发 XXX 功能」「实现 XXX」「改造 XXX」等
- 涉及多文件、多模块、跨 digger/construction 的改动
- 用户提供方案文档要求落地

#### 可跳过的情况

- 单文件、单方法的小幅修改（如修 typo、改一个字符串）
- 用户明确说「直接改」「不用写文档」

### 7.1 新增 Android Activity（如产品矩阵、设置子页）

1. 在合适包下创建 `XxxActivity`，继承 `BaseUnitActivity` 或 `BaseActivity`。
2. 创建 `res/layout/activity_xxx.xml`，根节点为 `<androidx.constraintlayout.widget.ConstraintLayout>` 或项目常用根布局；若需底部按钮栏，包含 `ll_bottom` 等 id。
3. 使用 ViewBinding，在 Activity 中 `ActivityXxxBinding.inflate(getLayoutInflater())`。
4. 定义 `TAG`，关键逻辑用 `Logger.MAIN.d/e` 打日志。
5. 在 `AndroidManifest.xml` 中注册；若需被 DRouter/ARouter 打开，在对应路由表/模块配置中注册。

### 7.2 新增接口与 Model

- 在 `com.fj.digger.net.http` 或对应模块网络层添加调用；实体类与项目现有 Gson/序列化方式一致。

### 7.3 分支

- 业务分支：`biz/业务名/版本或类型`（如 `biz/digital_construction/v1.0.0_xxx`）；开发：`dev`；特性：`feature/开发者名`；发布：`master`。提交前关注 IDE「问题」与 lint。

## 8. 检查清单（开发/Review 时参考）

- [ ] **功能开发**：是否遵循 7.0 先计划后执行流程？多文件/跨模块改动是否已生成修改计划文档并获用户确认？
- [ ] 新类是否放在正确包下（digger / construction / gnss）？设置页是否在 `ui/activity/setting`？
- [ ] 是否使用 Java 编写（未引入 Kotlin）？
- [ ] Activity 是否继承 BaseUnitActivity/BaseActivity/BaseTitleBarActivity 并使用 ViewBinding？
- [ ] 底部操作栏是否使用 ll_bottom + IconButton（上一步/下一步/确定），未单独写一套底部栏？
- [ ] 文字颜色是否使用 mc_color_text_title / title2 / title3 / tip，Toast 是否使用 MyToast？
- [ ] 是否使用 Logger.MAIN/CLOUD 而非 Log？重要方法是否有中文注释？
- [ ] 新文案是否先查已有 string（含 values 与 values-zh-rCN），中文一致则复用 key，否则在 res/values/strings.xml 最下面新增？
- [ ] 产品矩阵/机器类型/设备/定位源相关逻辑是否与 ProductMatrixConfig、AllMachineType、AllModelType、DeviceTypeXxx 一致？
- [ ] 从设备配置等入口进入产品矩阵时是否处理返回按钮与「仅机器类型变化时重启」逻辑？
- [ ] 权限是否使用 XXPermissions？targetSdkVersion<30 时是否避免 MANAGE_EXTERNAL_STORAGE？
- [ ] 路由与 DI（DRouter/ARouter/Hilt）是否在对应配置中注册？
- [ ] 坐标转换：平推是否通过桥接挖机 CoordHelper（B 系）实现？挖机侧是否仅新增方法、未改原有实现？
- [ ] 跨模块设置桥接：是否遵循单向同步（挖机→平推）、入口统一、EventBus 实时通知原则？挖机保存时是否显式调用 `GraderDataManager.saveDeviceProfile()`？