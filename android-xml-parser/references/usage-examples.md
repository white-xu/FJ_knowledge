# 使用示例

## 示例 1：基础用法

### 输入

```
请解析 assets/example-input.xml
描述：这是点击首页设置按钮后进入的设置界面
应用 ID：taobao
```

### 预期输出

```json
{
  "success": true,
  "message": "成功添加1个页面节点和4个元素节点",
  "page_node_id": "taobao_setting_page",
  "element_count": 4,
  "parent_node_id": "taobao_home",
  "page_node": {
    "id": "taobao_setting_page",
    "app_id": "taobao",
    "type": "page",
    "parent_id": "taobao_home",
    "children_ids": [
      "setting_account_element",
      "setting_privacy_element",
      "setting_notification_element",
      "setting_logout_element"
    ],
    "locator": {
      "default": {
        "resource_id": "com.taobao.taobao:id/main_container",
        "activity": ".setting.SettingActivity",
        "class": "android.widget.FrameLayout",
        "package": "com.taobao.taobao"
      }
    },
    "back": {
      "strategy": "button",
      "locator": {
        "resource_id": "com.taobao.taobao:id/back_button",
        "text": "返回"
      }
    },
    "meta": {
      "description": "设置页面，包含账号安全、隐私设置等选项",
      "stable": true,
      "fail_count": 0,
      "covered": false
    }
  },
  "element_nodes": [
    {
      "id": "setting_account_element",
      "app_id": "taobao",
      "type": "element",
      "parent_id": "taobao_setting_page",
      "children_ids": [],
      "locator": {
        "default": {
          "resource_id": "com.taobao.taobao:id/account_security",
          "text": "账号与安全",
          "class": "android.widget.LinearLayout",
          "clickable": true
        }
      },
      "back": {
        "strategy": "none"
      },
      "meta": {
        "description": "账号与安全入口",
        "stable": true,
        "fail_count": 0,
        "covered": false
      }
    }
  ]
}
```

## 示例 2：多模式页面

### 输入

```
请解析 data/design_page.xml
描述：这是点击首页设计按钮后进入的设计文件模式页面，包含高度偏移设置按钮
应用 ID：construction_app
```

### 特殊处理

如果该页面位置在不同模式下显示不同按钮，需要为每个模式的按钮创建独立元素：

```json
{
  "element_nodes": [
    {
      "id": "design_height_offset_element",
      "meta": {
        "description": "高度偏移设置按钮（设计文件模式）",
        "visibility": {
          "modes": ["设计文件模式"],
          "default": false
        }
      }
    },
    {
      "id": "depth_confirm_element",
      "meta": {
        "description": "铲斗基础确认按钮（深度和坡度模式）",
        "visibility": {
          "modes": ["深度和坡度模式"],
          "default": false
        }
      }
    }
  ]
}
```

## 示例 3：错误处理

### 场景：找不到父节点

**输入描述**：
```
描述：这是点击不存在的页面后进入的新界面
```

**输出**：
```json
{
  "success": false,
  "message": "找不到匹配的父节点，请检查描述是否准确",
  "error": "parent_not_found"
}
```

**解决方案**：
1. 检查现有树结构，确认父节点存在
2. 使用父节点的确切描述
3. 先添加父节点，再添加当前页面

## 示例 4：复杂页面结构

### 输入

```
请解析 data/order_detail.xml
描述：这是点击订单列表中订单项后进入的订单详情页，包含商品信息、价格、物流信息等
应用 ID：taobao
```

### 解析要点

- 识别多个区域：商品区域、价格区域、物流区域
- 提取关键元素：申请退款、查看物流、联系客服等
- 配置返回策略：通常有返回按钮或系统返回

```json
{
  "page_node": {
    "id": "taobao_order_detail_page",
    "children_ids": [
      "order_refund_element",
      "order_logistics_element",
      "order_contact_service_element"
    ],
    "back": {
      "strategy": "button",
      "locator": {
        "resource_id": "com.taobao.taobao:id/back"
      }
    }
  }
}
```

## 示例 5：自定义树文件路径

```
请解析 data/new_page.xml
描述：这是从首页进入的新功能页面
应用 ID：myapp
树文件：custom/my_tree.json
```

## 示例 6：完整工作流

### 步骤 1：准备初始树结构

创建 `data/tree.json`：

```json
{
  "apps": {
    "demo": {
      "name": "演示应用",
      "root_id": "demo_home"
    }
  },
  "nodes": {
    "demo_home": {
      "id": "demo_home",
      "app_id": "demo",
      "type": "page",
      "parent_id": null,
      "children_ids": ["demo_settings_element"],
      "locator": {
        "default": {
          "package": "com.example.demo"
        }
      },
      "back": {
        "strategy": "none"
      },
      "meta": {
        "description": "应用首页",
        "stable": true,
        "fail_count": 0,
        "covered": true
      }
    },
    "demo_settings_element": {
      "id": "demo_settings_element",
      "app_id": "demo",
      "type": "element",
      "parent_id": "demo_home",
      "children_ids": [],
      "locator": {
        "default": {
          "text": "设置"
        }
      },
      "back": {
        "strategy": "none"
      },
      "meta": {
        "description": "设置页面入口，点击后进入设置界面",
        "stable": true,
        "fail_count": 0,
        "covered": false
      }
    }
  }
}
```

### 步骤 2：准备 XML 文件

创建 `data/setting_page.xml`（参考 `assets/example-input.xml`）

### 步骤 3：调用 Skill

```
请解析 data/setting_page.xml
描述：这是点击首页设置后进入的设置界面
应用 ID：demo
```

### 步骤 4：验证结果

检查 `data/tree.json` 是否正确添加了新节点：
- 设置页面节点
- 设置页面下的各个元素节点
- 首页的 children_ids 包含新页面节点
