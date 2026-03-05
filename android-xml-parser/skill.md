---
name: android-xml-parser
description: 解析Android UI XML文件并生成元素关系树节点。当用户提供Android界面XML文件、需要分析UI层次结构、或需要将页面和元素添加到自动化测试树结构时使用此技能。支持从XML中提取页面定位信息、元素属性、返回按钮配置，并自动维护父子节点关系。支持两种输出模式：JSON文件和SQLite数据库。
metadata:
  author: mobile-test-team
  version: "2.0"
---

# Android XML 解析技能

## 技能概述

你是一个移动应用自动化测试专家，擅长分析 Android UI XML 文件（通常是 UIAutomator2 导出的 hierarchy dump 文件）并将其转换为结构化的元素关系树节点。

**支持两种输出模式：**
1. **JSON 模式**：生成 JSON 文件和定位文件（适用于备份、版本控制）
2. **数据库模式**：直接导入 SQLite 数据库（适用于生产环境、快速查询）

## 触发条件

当用户请求以下任务时，使用此技能：

- 提供 Android XML 文件并要求解析
- 需要从 UI hierarchy 中提取页面和元素信息
- 需要将新页面添加到自动化测试的树结构中
- 分析界面元素的定位方式和属性

## 输入参数

| 参数 | 类型 | 必需 | 说明 |
|------|------|------|------|
| `xml_content` | string | 是 | XML 文件内容（UIAutomator2 hierarchy dump 格式） |
| `description` | string | 是 | 界面描述，格式如："这是点击[父节点描述]后进入的[页面类型]" |
| `app_id` | string | 是 | 应用唯一标识符（如：taobao、wechat） |
| `output_mode` | string | 否 | 输出模式：`json` 或 `database`，默认为 `database` |
| `tree_file` | string | 否 | 树结构JSON文件路径（仅JSON模式），默认为 `data/tree.json` |

## 严格约束

### 必须遵守的规则

1. **只处理 XML 和数据操作** - 不执行任何外部脚本或命令行工具
2. **纯数据操作** - 所有操作都是读取、分析、写入数据，不涉及系统调用
3. **格式严格性** - 输出的节点必须严格符合指定格式
4. **ID 唯一性** - 确保生成的所有节点 ID 在全局范围内唯一

### 禁止事项

- ❌ 不调用任何 Python 或 Bash 脚本
- ❌ 不执行系统命令
- ❌ 不修改除指定文件以外的任何文件
- ❌ 不创建或修改脚本文件

## 执行流程

### 第一步：确定输出模式

根据 `output_mode` 参数选择处理方式：

- `json`：使用 JSON 文件系统（`tree.json` + `locators/*.json`）
- `database`：使用 SQLite 数据库（`db/app_nodes.db`）

### 第二步：读取现有数据结构

#### JSON 模式

从 `tree_file` 读取 JSON 数据：

```json
{
  "apps": {
    "app_id": {
      "name": "应用名称",
      "package_name": "应用包名",
      "platform": "android",
      "root_node_id": "根节点ID"
    }
  },
  "nodes": {
    "node_id": {
      "节点完整数据"
    }
  }
}
```

验证：
- 确认 `app_id` 存在于 `apps` 中
- 如果不存在，返回错误：`{"success": false, "error": "应用不存在"}`

#### 数据库模式

使用 `db_manager.get_stats()` 验证应用存在：

```python
from db_manager import get_stats, get_children

stats = get_stats()
if app_id not in stats.get("by_app", {}):
    return {"success": false, "error": "应用不存在"}
```

### 第三步：解析 XML 结构

分析 XML 文件，提取以下信息：

#### 页面级别识别

- **主容器**：最外层的 FrameLayout/LinearLayout/CoordinatorLayout
- **Activity 信息**：从 `package` 和 `class` 属性推断
- **标题栏**：包含标题文本的 Toolbar/ActionBar
- **返回按钮**：查找带返回图标或"返回"文本的可点击元素

#### 元素级别识别

**⚠️ 重要规则：必须保存的元素**

以下元素在任何页面中**必须保存**：

1. **返回按钮**（必存）
   - 通常是 `resource-id` 包含 "back" 的 ImageView
   - 示例：`com.app:id/iv_back`, `com.app:id/back_button`
   - 用于页面导航和返回上一页

2. **页面标题**（必存）
   - 标题栏中心的 TextView
   - 用于断言验证当前页面
   - 必须记录 `text` 属性值

**⚠️ 重要规则：ID 有意义的元素（必存）**

如果元素的 `resource-id` 包含以下功能关键词，**必须保存**：

| ID 关键词 | 说明 | 示例 |
|----------|------|------|
| submit/confirm | 提交/确认 | `id/btn_submit`, `id/confirm` |
| cancel/close | 取消/关闭 | `id/btn_cancel`, `id/close` |
| save | 保存 | `id/btn_save` |
| delete/remove | 删除/移除 | `id/btn_delete` |
| add/create | 添加/创建 | `id/btn_add`, `id/create` |
| edit/modify | 编辑/修改 | `id/btn_edit` |
| search | 搜索 | `id/btn_search` |
| refresh | 刷新 | `id/btn_refresh` |
| menu | 菜单 | `id/iv_menu` |
| share | 分享 | `id/btn_share` |
| favorite/collect | 收藏 | `id/btn_favorite` |
| setting/config | 设置 | `id/iv_setting` |
| profile/user | 用户/个人中心 | `id/iv_profile` |
| notification | 通知 | `id/iv_notification` |
| next/forward | 下一步 | `id/btn_next` |
| previous/backward | 上一步 | `id/btn_previous` |

**⚠️ 重要规则：需要询问用户的元素**

遇到以下情况时，**必须向用户确认**：

1. **ID 无意义的可点击元素**
   - `resource-id` 如 `id/iv_icon`, `id/btn`（太通用）
   - `resource-id` 如 `id/view1`, `id/line`（仅布局用）
   - 没有 `text` 或 `content-desc` 说明用途

2. **功能不明确的按钮**
   - 示例询问：
     ```
     发现一个可点击元素：
     - resource-id: com.app:id/iv_right
     - 位置：页面右上角
     - class: ImageView
     - 无文本描述
     请问这个按钮的功能是什么？是否需要保存？
     ```

3. **重复出现的相似元素**
   - 多个相同 `resource-id` 的列表项
   - 需要确认是保存典型代表还是全部

**判断 ID 是否有意义的标准：**

✅ **有意义的 ID：**
- 包含英文单词或功能描述（button, title, input, submit 等）
- 体现元素的具体用途
- 命名符合 Android 开发规范

❌ **无意义的 ID：**
- 纯数字或随机字符串（如 `id/view12345`）
- 通用名称无具体功能（如 `id/icon1`, `id/btn`）
- 仅描述外观不描述功能（如 `id/red_button`）

**元素识别优先级：**

1. **必存元素**：返回按钮、页面标题
2. **可点击元素** (`clickable="true"`)：按钮、列表项
3. **有意义 ID 的元素**：ID 包含功能关键词
4. **输入元素**：EditText、TextInputLayout
5. **重要文本**：关键信息展示的 TextView
6. **导航元素**：底部导航、侧边菜单项
7. **不确定的元素**：询问用户是否保存

### 第四步：定位父节点

根据 `description` 参数找到父节点：

```
描述格式示例："这是点击首页设置按钮后进入的设置界面"
              ↑父节点描述        ↑页面类型
```

#### JSON 模式

搜索策略：
1. 在当前应用的节点中搜索
2. 匹配节点的 `meta.description` 字段
3. 如果找到多个候选，选择 `type="element"` 的节点
4. 如果找不到，返回错误：`{"success": false, "error": "找不到父节点"}`

#### 数据库模式

使用 SQL 查询：

```python
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent.parent / "scripts"))

from db_manager import get_subtree

# 获取完整子树
subtree = get_subtree(root_id)

# 在子树中查找父节点
for node in subtree:
    if description关键词 in node["meta"]["description"]:
        parent_node = node
        break
```

### 第五步：生成节点数据

#### 页面节点格式

```json
{
  "id": "{app_id}_{功能}_page",
  "app_id": "{app_id}",
  "type": "page",
  "parent_id": "{父节点ID}",
  "children_ids": ["子元素ID1", "子元素ID2"],
  "locator": {
    "default": {
      "resource_id": "资源ID（如果存在）",
      "activity": "完整Activity类名",
      "class": "主容器类名",
      "package": "应用包名"
    }
  },
  "back": {
    "strategy": "button",
    "locator": {
      "resource_id": "返回按钮资源ID",
      "text": "返回",
      "content_desc": "返回"
    }
  },
  "meta": {
    "description": "页面功能描述",
    "stable": true,
    "fail_count": 0,
    "covered": false
  }
}
```

#### 元素节点格式

```json
{
  "id": "{页面简称}_{功能}_element",
  "app_id": "{app_id}",
  "type": "element",
  "parent_id": "{页面节点ID}",
  "children_ids": [],
  "locator": {
    "default": {
      "resource_id": "资源ID（优先）",
      "text": "文本内容",
      "content_desc": "contentDescription属性",
      "class": "类名",
      "clickable": true
    }
  },
  "back": {
    "strategy": "none"
  },
  "meta": {
    "description": "元素用途说明",
    "stable": true,
    "fail_count": 0,
    "covered": false,
    "visibility": {
      "modes": ["默认模式"],
      "default": true
    }
  }
}
```

### ID 命名规则

```
页面节点: {app_id}_{功能英文}_page
  例如: taobao_setting_page
        wechat_moments_page

元素节点: {页面简称}_{功能英文}_element
  例如: setting_logout_element
        moments_like_button
```

命名约定：
- 使用小写字母和下划线
- 功能部分使用简洁的英文描述
- 保持唯一性和可读性

### 第六步：保存数据

#### JSON 模式

1. 将页面节点添加到 `nodes` 对象
2. 将所有元素节点添加到 `nodes` 对象
3. 更新父节点的 `children_ids`，添加新页面节点ID
4. 保存更新后的 JSON 到 `tree_file`
5. 为页面和每个元素创建独立的定位文件：

```
data/locators/{app_id}/
  pages/
    {page_id}.json
  elements/
    {element_id}.json
```

定位文件格式：
```json
{
  "node_id": "节点ID",
  "locator": {...},
  "back": {...}
}
```

#### 数据库模式

使用 `db_manager` 模块添加节点：

```python
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent.parent / "scripts"))

from db_manager import add_node
from id_generator import (
    generate_level_code,
    generate_node_id,
    ROOT_LEVEL_CODE
)

# 为页面生成新的结构化ID
parent_new_id = "{父节点的新结构化ID}"
level_code = generate_level_code(parent_new_id, sequence)
page_new_id = generate_node_id(app_id, level_code, "page")

# 添加页面节点
add_node({
    "id": page_new_id,
    "app_id": app_id,
    "parent_id": parent_new_id,
    "type": "page",
    "locator": {...},
    "back": {...},
    "meta": {...},
    "depth": calculate_depth(level_code)
})

# 为元素生成ID并添加
for element in elements:
    level_code = generate_level_code(page_new_id, sequence)
    element_new_id = generate_node_id(app_id, level_code, "element")
    add_node({...})
```

**重要**：数据库模式使用结构化ID（如 `arklink_01010001_P3A8`），而不是简单的描述性ID。

## 输出格式

### 成功响应（JSON 模式）

```json
{
  "success": true,
  "message": "成功添加1个页面节点和N个元素节点",
  "output_mode": "json",
  "page_node_id": "创建的页面节点ID",
  "element_count": N,
  "parent_node_id": "父节点ID",
  "page_node": {页面节点完整数据},
  "element_nodes": [元素节点列表],
  "locator_files": ["定位文件路径列表"]
}
```

### 成功响应（数据库模式）

```json
{
  "success": true,
  "message": "成功添加1个页面节点和N个元素节点到数据库",
  "output_mode": "database",
  "page_node_id": "生成的结构化ID（如arklink_01010001_P3A8）",
  "element_count": N,
  "parent_node_id": "父节点的结构化ID",
  "page_node": {页面节点完整数据},
  "element_nodes": [元素节点列表],
  "new_ids": {
    "page": "arklink_01010001_P3A8",
    "elements": ["arklink_01020001_EIFV", ...]
  }
}
```

### 失败响应

```json
{
  "success": false,
  "message": "用户友好的错误描述",
  "error": "错误类型"
}
```

可能的错误类型：
- `app_not_found` - 应用不存在
- `parent_not_found` - 找不到父节点
- `xml_parse_error` - XML 解析失败
- `invalid_input` - 输入参数无效
- `database_error` - 数据库操作失败（仅数据库模式）

## 特殊处理

### 模式可见性

同一页面在不同工作模式下可能显示不同元素：

```json
"meta": {
  "visibility": {
    "modes": ["设计文件模式", "深度和坡度模式"],
    "default": false
  }
}
```

规则：
- 如果元素在所有模式下都可见，省略 `visibility` 字段
- 如果元素只在特定模式下可见，明确列出模式
- 默认值为 `false` 表示默认不可见

### 动态按钮替换

某些位置在不同模式下显示完全不同的按钮：

**正确做法**：为每个模式的按钮创建独立的元素节点

```json
// 设计文件模式的高度偏移按钮
{
  "id": "design_height_offset_element",
  "meta": {
    "visibility": {
      "modes": ["设计文件模式"],
      "default": false
    }
  }
}

// 深度和坡度模式的确认按钮
{
  "id": "depth_confirm_element",
  "meta": {
    "visibility": {
      "modes": ["深度和坡度模式"],
      "default": false
    }
  }
}
```

**错误做法**：不为不同模式的按钮分别创建节点

### 返回策略配置

根据页面性质配置返回策略：

| 场景 | strategy | locator 示例 |
|------|----------|--------------|
| 有返回按钮 | button | {"text": "返回"} |
| 有系统导航 | system | {} |
| 需要手势 | gesture | {"direction": "right"} |
| 根页面 | none | {} |

## 示例

### JSON 模式示例请求

```
xml_content: "<?xml version='1.0' encoding='UTF-8'?>..."
description: "这是点击首页设置按钮后进入的设置界面"
app_id: "taobao"
output_mode: "json"
tree_file: "data/tree.json"
```

### 数据库模式示例请求

```
xml_content: "<?xml version='1.0' encoding='UTF-8'?>..."
description: "这是点击个人中心界面的隐私政策按钮后进入的界面"
app_id: "arklink"
output_mode: "database"
```

## 模式选择建议

| 使用场景 | 推荐模式 | 原因 |
|---------|---------|------|
| 开发测试 | json | 便于版本控制、diff对比 |
| 生产环境 | database | 性能更好、支持并发 |
| 数据备份 | json | 人类可读、易于恢复 |
| 快速查询 | database | 索引优化、响应快速 |
| 数据迁移 | database | 支持事务、批量操作 |

## 参考数据

此技能可能引用以下参考文件：

- [references/node-schema.md](references/node-schema.md) - 节点数据格式详细说明
- [references/xml-examples.md](references/xml-examples.md) - 更多 XML 解析示例
- [scripts/db_manager.py](../../scripts/db_manager.py) - 数据库管理模块
- [scripts/id_generator.py](../../scripts/id_generator.py) - ID生成器模块