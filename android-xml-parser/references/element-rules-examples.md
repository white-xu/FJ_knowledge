# 元素识别规则应用示例

本文档展示如何在实际 XML 解析中应用元素识别规则。

## 示例 1：必须保存的元素

### 返回按钮（必存）

```xml
<node resource-id="com.app:id/iv_back"
      class="android.widget.ImageView"
      clickable="true"
      content-desc="返回"/>
```

✅ **必须保存** - ID 包含 "back"，且 content-desc 为"返回"

```json
{
  "id": "page_back_button",
  "locator": {
    "default": {
      "resource_id": "com.app:id/iv_back",
      "content_desc": "返回"
    }
  },
  "meta": {
    "description": "返回按钮，点击返回上一页面"
  }
}
```

### 页面标题（必存）

```xml
<node text="设置"
      resource-id="com.app:id/tv_title"
      class="android.widget.TextView"/>
```

✅ **必须保存** - 用于断言验证当前页面

```json
{
  "id": "page_title",
  "locator": {
    "default": {
      "resource_id": "com.app:id/tv_title",
      "text": "设置"
    }
  },
  "meta": {
    "description": "页面标题，显示'设置'，用于断言验证"
  }
}
```

## 示例 2：ID 有意义的元素（必存）

### 提交按钮

```xml
<node resource-id="com.app:id/btn_submit"
      class="android.widget.Button"
      text="提交"
      clickable="true"/>
```

✅ **必须保存** - ID 包含 "submit" 关键词

### 保存按钮

```xml
<node resource-id="com.app:id/iv_save"
      class="android.widget.ImageView"
      clickable="true"/>
```

✅ **必须保存** - ID 包含 "save" 关键词

### 删除按钮

```xml
<node resource-id="com.app:id/btn_delete"
      class="android.widget.Button"
      text="删除"
      clickable="true"/>
```

✅ **必须保存** - ID 包含 "delete" 关键词

## 示例 3：需要询问用户的元素

### 功能不明确的按钮

```xml
<node resource-id="com.app:id/iv_right"
      class="android.widget.ImageView"
      clickable="true"
      bounds="[1000,10][1080,90]"/>
```

❓ **需要询问用户**

```
发现一个可点击元素：
- resource-id: com.app:id/iv_right
- 位置：页面右上角
- class: ImageView
- 无文本描述

请问这个按钮的功能是什么？是否需要保存？
```

### 无意义的 ID

```xml
<node resource-id="com.app:id/icon1"
      class="android.widget.ImageView"
      clickable="true"/>
```

❓ **需要询问用户** - ID "icon1" 不包含功能信息

```
发现一个可点击元素：
- resource-id: com.app:id/icon1
- class: ImageView
- 可点击：是

请问这个图标按钮的功能是什么？是否需要保存？
```

### 纯布局元素

```xml
<node resource-id="com.app:id/view_divider"
      class="android.view.View"
      clickable="false"/>
```

❌ **不保存** - 仅用于布局分隔，不可点击，ID 仅描述外观

## 示例 4：特殊情况处理

### 列表项（带索引的 ID）

```xml
<!-- 第一项 -->
<node resource-id="com.app:id/item_0"
      text="选项1"
      clickable="true"/>

<!-- 第二项 -->
<node resource-id="com.app:id/item_1"
      text="选项2"
      clickable="true"/>

<!-- 第三项 -->
<node resource-id="com.app:id/item_2"
      text="选项3"
      clickable="true"/>
```

✅ **保存典型代表** - 保存第一个，在描述中说明是列表项

```json
{
  "id": "page_list_item",
  "locator": {
    "default": {
      "resource_id": "com.app:id/item",
      "text": "选项1"
    }
  },
  "meta": {
    "description": "列表项示例，实际列表包含多个相同ID的项"
  }
}
```

### 动态 ID 但有文本

```xml
<node resource-id="com.app:id/button_12345"
      text="确认"
      class="android.widget.Button"
      clickable="true"/>
```

✅ **保存** - 虽然 ID 包含数字，但有明确的文本 "确认"

### 可点击但没有 ID 的元素

```xml
<node text="点击这里"
      class="android.widget.TextView"
      clickable="true"/>
```

✅ **保存** - 使用 text 作为主要定位方式

```json
{
  "id": "page_click_here",
  "locator": {
    "default": {
      "text": "点击这里",
      "class": "android.widget.TextView"
    }
  }
}
```

## 示例 5：多个功能按钮的页面

```xml
<!-- 页面结构 -->
<node resource-id="com.app:id/main_container">
  <!-- 返回按钮 - 必存 -->
  <node resource-id="com.app:id/iv_back"/>

  <!-- 标题 - 必存 -->
  <node resource-id="com.app:id/tv_title" text="详情"/>

  <!-- 分享按钮 - 必存（ID有意义） -->
  <node resource-id="com.app:id/iv_share" clickable="true"/>

  <!-- 收藏按钮 - 必存（ID有意义） -->
  <node resource-id="com.app:id/iv_favorite" clickable="true"/>

  <!-- 右上角图标 - 需要询问 -->
  <node resource-id="com.app:id/iv_more" clickable="true"/>

  <!-- 确认按钮 - 必存（ID有意义） -->
  <node resource-id="com.app:id/btn_confirm" text="确认"/>

  <!-- 取消按钮 - 必存（ID有意义） -->
  <node resource-id="com.app:id/btn_cancel" text="取消"/>

  <!-- 纯装饰的图标 - 不存 -->
  <node resource-id="com.app:id/icon_decoration" clickable="false"/>
</node>
```

**处理结果：**

| 元素 | ID | 是否保存 | 原因 |
|------|-----|---------|------|
| 返回按钮 | `iv_back` | ✅ | 必存元素 |
| 标题 | `tv_title` | ✅ | 必存元素 |
| 分享 | `iv_share` | ✅ | ID有意义（share） |
| 收藏 | `iv_favorite` | ✅ | ID有意义（favorite） |
| 更多 | `iv_more` | ❓ | 需要询问功能 |
| 确认 | `btn_confirm` | ✅ | ID有意义（confirm） |
| 取消 | `btn_cancel` | ✅ | ID有意义（cancel） |
| 装饰图标 | `icon_decoration` | ❌ | 不可点击，仅装饰 |

## 最佳实践

### 1. 优先级顺序

在解析 XML 时，按以下优先级处理：

```
1. 返回按钮和页面标题（必存）
2. ID 包含功能关键词的元素（必存）
3. 可点击且有明确文本的元素
4. 其他可点击元素（询问用户）
5. 纯布局元素（不保存）
```

### 2. 快速判断流程

```
发现元素
  ↓
是否可点击？
  ├─ 否 → 仅布局，不保存
  └─ 是 ↓
     是否有返回/标题特征？
       ├─ 是 → 必存
       └─ 否 ↓
          ID 是否有意义？
            ├─ 是 → 必存
            └─ 否 ↓
               是否有明确文本/描述？
                 ├─ 是 → 保存
                 └─ 否 → 询问用户
```

### 3. 用户询问模板

```
发现一个${element_type}：
- resource-id: ${resource_id}
- 位置：${position}
- class: ${class}
- 可点击：${clickable}
- 文本：${text}

请问这个${element_type}的功能是什么？是否需要保存到元素树中？
```

## 常见错误

### ❌ 错误 1：忽略返回按钮

**错误行为**：认为返回按钮是标准元素而不保存

**正确做法**：所有页面的返回按钮都必须保存

### ❌ 错误 2：过度保存

**错误行为**：保存所有布局元素，包括分隔线、空白View等

**正确做法**：只保存可交互或有意义的元素

### ❌ 错误 3：不询问用户

**错误行为**：遇到不明确的元素，直接跳过或直接保存

**正确做法**：必须向用户确认功能后再决定是否保存

### ❌ 错误 4：忽略有意义的 ID

**错误行为**：只看可点击性，不看 ID 含义

**正确做法**：ID 包含功能关键词的元素必须保存