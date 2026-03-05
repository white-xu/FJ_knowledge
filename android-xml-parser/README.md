# Android XML Parser Skill

## 概述

这是一个用于解析 Android UI XML 文件并生成元素关系树节点的 Claude Skill。

## 功能

- 从 Android UIAutomator2 导出的 XML 文件中解析页面结构
- 自动识别页面和可交互元素
- 生成符合规范的节点数据格式
- 维护元素间的父子关系
- 支持多模式可见性配置
- 处理动态按钮替换场景

## 安装

### 方法 1：复制到 Claude Skills 目录

```bash
# Windows
xcopy /E /I android-xml-parser %USERPROFILE%\.claude\skills\android-xml-parser

# macOS/Linux
cp -r android-xml-parser ~/.claude/skills/
```

### 方法 2：符号链接

```bash
# Windows (管理员权限)
mklink /D "%USERPROFILE%\.claude\skills\android-xml-parser" "android-xml-parser"

# macOS/Linux
ln -s $(pwd)/android-xml-parser ~/.claude/skills/android-xml-parser
```

## 使用方法

### 基本用法

在 Claude Code 中，直接提供 XML 文件和描述：

```
请解析 data/setting_page.xml，描述为"这是点击首页设置按钮后进入的设置界面"，应用ID为 taobao
```

### 详细参数

```
请解析 Android XML 文件：
- XML 文件：data/setting_page.xml
- 描述：这是点击首页我的淘宝后进入的个人中心，包含订单、收藏、设置等入口
- 应用 ID：taobao
- 树文件：data/tree.json（可选，默认为 data/tree.json）
```

## 文件结构

```
android-xml-parser/
├── SKILL.md                    # 主技能定义文件
├── README.md                   # 本文件
├── references/                 # 参考文档
│   └── node-schema.md          # 节点数据格式说明
└── assets/                     # 示例数据
    ├── example-tree.json       # 示例树结构
    └── example-input.xml       # 示例输入 XML
```

## 输入要求

### XML 文件

- 必须是 UIAutomator2 导出的 hierarchy dump 格式
- 文件大小建议 < 500KB
- 包含完整的节点属性信息

### 描述格式

推荐格式：`这是点击<父节点描述>后进入的<页面类型>`

示例：
- ✅ "这是点击首页设置按钮后进入的设置界面"
- ✅ "这是点击消息列表项后进入的聊天详情页"
- ❌ "设置页面"（太简单）
- ❌ "新界面"（无意义）

## 输出格式

成功时返回：

```json
{
  "success": true,
  "message": "成功添加1个页面节点和N个元素节点",
  "page_node_id": "页面节点ID",
  "element_count": N,
  "parent_node_id": "父节点ID",
  "page_node": {页面节点数据},
  "element_nodes": [元素节点列表]
}
```

## 特性

### 1. 智能元素识别

- 优先识别可点击元素 (`clickable=true`)
- 提取多种定位方式：resource-id、text、content-desc、class
- 自动推断 Activity 名称

### 2. 多模式支持

同一页面在不同工作模式下的元素可见性：

```json
"meta": {
  "visibility": {
    "modes": ["设计文件模式"],
    "default": false
  }
}
```

### 3. 动态按钮处理

为不同模式的按钮创建独立节点，避免冲突。

## 元素识别规则

### 必须保存的元素

以下元素在任何页面都必须保存：

1. **返回按钮**
   - 通常是 `resource-id` 包含 "back" 的 ImageView
   - 示例：`com.app:id/iv_back`, `com.app:id/back_button`
   - 定位方式优先级：resource-id > content-desc ("返回") > 点击位置

2. **页面标题**
   - 通常是标题栏中心的 TextView
   - 用于断言验证当前页面
   - 示例：`com.app:id/tv_title`, `com.app:id/title`
   - 必须记录 `text` 属性

### ID 有意义的元素

如果元素的 `resource-id` 包含有意义的信息，**必须保存**：

| ID 关键词 | 说明 | 示例 |
|----------|------|------|
| submit/confirm | 提交/确认按钮 | `id/btn_submit`, `id/confirm` |
| cancel/close | 取消/关闭按钮 | `id/btn_cancel`, `id/close` |
| save | 保存按钮 | `id/btn_save` |
| delete/remove | 删除/移除按钮 | `id/btn_delete`, `id/remove` |
| add/create | 添加/创建按钮 | `id/btn_add`, `id/create` |
| edit/modify | 编辑/修改按钮 | `id/btn_edit`, `id/modify` |
| search | 搜索按钮 | `id/btn_search`, `id/search` |
| refresh | 刷新按钮 | `id/btn_refresh`, `id/refresh` |
| menu | 菜单按钮 | `id/iv_menu`, `id/menu` |
| share | 分享按钮 | `id/btn_share`, `id/share` |
| favorite/collect | 收藏按钮 | `id/btn_favorite`, `id/collect` |
| setting/config | 设置按钮 | `id/iv_setting`, `id/config` |
| profile/user | 用户/个人中心 | `id/iv_profile`, `id/user` |
| notification | 通知按钮 | `id/iv_notification`, `id/notice` |
| next/forward | 下一步/前进 | `id/btn_next`, `id/forward` |
| previous/backward | 上一步/后退 | `id/btn_previous`, `id/backward` |

### 需要询问用户的元素

对于以下情况，**必须询问用户**是否保存：

1. **ID 无意义且不可点击的元素**
   - 例如：`id/view1`, `id/line`, `id/space`
   - 这些元素通常仅用于布局

2. **功能不明确的按钮**
   - `resource-id` 如 `id/iv_icon`, `id/btn`（太通用）
   - 没有 `text` 或 `content-desc` 说明用途
   - 示例询问：
     ```
     发现一个可点击的图标按钮：
     - resource-id: com.app:id/iv_right
     - 位置：页面右上角
     - 无文本描述
     请问这个按钮的功能是什么？是否需要保存？
     ```

3. **重复出现的相似元素**
   - 多个相同 `resource-id` 的列表项
   - 需要确认是选择典型代表还是全部保存

### 判断 ID 是否有意义的标准

**有意义的 ID 特征：**
- 包含英文单词或缩写（button, title, input 等）
- 体现元素功能或用途
- 命名符合 Android 开发规范

**无意义的 ID 特征：**
- 纯数字或随机字符串（如 `id/view12345`）
- 通用名称无具体功能（如 `id/icon1`, `id/btn`）
- 仅描述外观不描述功能（如 `id/red_button`, `id/big_text`）

### 特殊情况处理

#### 1. 没有任何 ID 的可点击元素

如果元素 `clickable="true"` 但没有 `resource-id`：
- 优先使用 `text` 或 `content-desc` 作为定位方式
- 如果都没有，使用 `class` + `index` 组合
- **必须询问用户**该元素的具体功能

#### 2. 动态生成的 ID

如 `id/item_0`, `id/item_1` 等带索引的 ID：
- 保存时去掉索引部分（如使用 `item` 作为基础 ID）
- 在描述中说明这是列表项

## 注意事项

1. **确保父节点存在**：描述中的父节点必须在树中已存在
2. **描述要清晰**：详细的描述有助于准确找到父节点
3. **ID 唯一性**：生成的节点 ID 在全局必须唯一
4. **备份数据**：操作前建议备份 tree.json 文件
5. **返回和标题必存**：返回按钮和页面标题是任何页面的必备元素
6. **有意义ID必存**：resource-id 包含功能关键词的元素必须保存
7. **不确定就问**：遇到不明确的元素，必须向用户确认

## 故障排查

### 找不到父节点

- 检查描述是否准确
- 确认父节点是否已在树中
- 使用节点的确切描述进行搜索

### 解析结果不符预期

- 检查 XML 文件格式是否正确
- 提供更详细的页面描述
- 可以在描述中说明主要元素

## 技术支持

如有问题或建议，请检查：
- `references/node-schema.md` - 详细的数据格式说明
- `assets/` - 示例数据参考

## 版本信息

- **版本**：1.0
- **作者**：mobile-test-team
- **最后更新**：2025-03-04
