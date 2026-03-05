# 节点数据格式详细说明

## 树结构整体格式

```json
{
  "apps": {
    "app_id": {
      "name": "应用名称",
      "root_id": "根节点ID"
    }
  },
  "nodes": {
    "node_id": {节点数据}
  }
}
```

## 节点类型

### 1. 页面节点 (type: "page")

表示应用中的一个完整页面/界面。

```json
{
  "id": "taobao_setting_page",
  "app_id": "taobao",
  "type": "page",
  "parent_id": "taobao_home",
  "children_ids": ["element_id_1", "element_id_2"],
  "locator": {
    "default": {
      "resource_id": "com.taobao.taobao:id/container",
      "activity": "com.taobao.taobao.SettingActivity",
      "class": "android.widget.FrameLayout",
      "package": "com.taobao.taobao"
    }
  },
  "back": {
    "strategy": "button",
    "locator": {
      "resource_id": "com.taobao.taobao:id/back",
      "text": "返回",
      "content_desc": "Navigate up"
    }
  },
  "meta": {
    "description": "设置页面",
    "stable": true,
    "fail_count": 0,
    "covered": false
  }
}
```

### 2. 元素节点 (type: "element")

表示页面中的可交互元素或重要组件。

```json
{
  "id": "setting_logout_element",
  "app_id": "taobao",
  "type": "element",
  "parent_id": "taobao_setting_page",
  "children_ids": [],
  "locator": {
    "default": {
      "resource_id": "com.taobao.taobao:id/logout_btn",
      "text": "退出登录",
      "class": "android.widget.Button",
      "clickable": true
    }
  },
  "back": {
    "strategy": "none"
  },
  "meta": {
    "description": "退出登录按钮",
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

## 字段说明

### 基础字段

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| id | string | 是 | 节点唯一标识符 |
| app_id | string | 是 | 所属应用ID |
| type | string | 是 | 节点类型：page 或 element |
| parent_id | string | 是 | 父节点ID |
| children_ids | array | 是 | 子节点ID列表 |

### locator 字段

定义元素的定位方式。

```json
"locator": {
  "default": {
    "resource_id": "资源ID（优先级最高）",
    "text": "文本内容",
    "content_desc": "contentDescription属性",
    "class": "类名",
    "package": "包名",
    "clickable": true/false,
    "checkable": true/false,
    "index": 0  // 同类元素索引
  }
}
```

### back 字段

定义从当前页面返回的方式。

| strategy | 说明 | locator 示例 |
|----------|------|--------------|
| button | 通过按钮返回 | {"text": "返回"} |
| system | 系统导航返回 | {} |
| gesture | 手势返回 | {"direction": "right", "duration": 500} |
| none | 无需返回（根页面） | {} |

### meta 字段

```json
"meta": {
  "description": "节点功能描述",
  "stable": true,          // 元素是否稳定（不易变化）
  "fail_count": 0,         // 定位失败次数
  "covered": false,        // 是否已被测试覆盖
  "visibility": {          // 可见性配置（可选）
    "modes": ["模式1", "模式2"],
    "default": true/false
  }
}
```

## 特殊场景

### 复杂定位策略

当单一定位方式不稳定时，可以配置多个备选策略：

```json
"locator": {
  "default": {
    "resource_id": "com.app:id/button"
  },
  "fallback_1": {
    "text": "确定",
    "class": "android.widget.Button"
  },
  "fallback_2": {
    "content_desc": "Confirm",
    "index": 0
  }
}
```

### 动态列表项

对于列表中的动态项，使用相对定位：

```json
{
  "id": "order_list_item_element",
  "locator": {
    "default": {
      "class": "android.widget.LinearLayout",
      "parent": "order_list_container",
      "index": "${item_index}"
    }
  }
}
```

### WebView 元素

对于 WebView 中的元素：

```json
{
  "id": "webview_submit_element",
  "locator": {
    "default": {
      "webview": true,
      "selector": "#submit-button",
      "text": "提交"
    }
  }
}
```

## 数据验证

### 必填字段检查

- 所有节点必须包含 `id`、`app_id`、`type`、`parent_id`、`children_ids`
- `locator.default` 至少包含一个定位属性
- `meta.description` 不能为空

### 引用完整性检查

- 所有 `parent_id` 必须存在于 `nodes` 中
- 所有 `children_ids` 必须指向存在的节点
- 根节点的 `parent_id` 可为 null 或特殊值（如 "root"）

### 数据一致性检查

- 父子关系必须双向一致
- `children_ids` 中的 ID 不应重复
- 应用 ID 必须在 `apps` 中注册

## 存储模式

### JSON 文件模式

在 JSON 文件模式中，节点数据存储在 `tree.json` 中，定位信息存储在 `locators/` 目录下的独立文件中：

```
data/
├── tree.json              # 树结构（不含 locator 和 back）
└── locators/
    └── {app_id}/
        ├── pages/         # 页面定位文件
        │   └── {node_id}.json
        └── elements/      # 元素定位文件
            └── {node_id}.json
```

定位文件格式：
```json
{
  "node_id": "节点ID",
  "locator": {...},
  "back": {...}
}
```

### 数据库模式

在数据库模式中，所有数据存储在 SQLite 数据库 `db/app_nodes.db` 中：

**表结构：**
```sql
CREATE TABLE app_nodes (
    id TEXT PRIMARY KEY,              -- 结构化ID（如 arklink_01010001_P3A8）
    app_id TEXT NOT NULL,
    parent_id TEXT,                   -- 父节点ID
    type TEXT NOT NULL,               -- 'root', 'page', 'element'
    locator TEXT,                     -- JSON格式的定位信息
    back TEXT,                        -- JSON格式的返回策略
    meta TEXT,                        -- JSON格式的元数据
    depth INTEGER NOT NULL,           -- 层级深度
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);
```

**结构化ID格式：**
```
{app_id}_{level_code}_{type_suffix}{random}
例如: arklink_01010001_P3A8
      |_____| |______| |__________|
      应用ID   层级编码   类型+随机码

层级编码:
- 01000000: 根节点
- 0101XXXX: 第一层
- 0102XXXX: 第二层
- ...

类型后缀:
- R: root
- P: page
- E: element
```

**数据库查询示例：**
```python
# 获取完整子树
subtree = get_subtree(root_id)

# 获取节点路径
path = get_path(node_id)

# 获取直接子节点
children = get_children(parent_id)

# 添加节点
add_node(node_data)

# 更新节点
update_node(node_id, updates)

# 删除节点（级联删除子节点）
delete_node(node_id)
```

### 模式对比

| 特性 | JSON 模式 | 数据库模式 |
|------|----------|-----------|
| ID 格式 | 描述性（如 `taobao_setting_page`） | 结构化（如 `arklink_01010001_P3A8`） |
| 定位信息 | 独立文件 | JSON 字段存储在表中 |
| 查询性能 | 需要加载整个文件 | 索引优化，快速查询 |
| 并发支持 | 不支持 | 支持（WAL模式） |
| 备份恢复 | 文件复制 | SQLite 备份工具 |
| 人类可读性 | 高 | 需要工具查看 |
| 版本控制 | 友好（diff可见） | 不友好（二进制文件） |
