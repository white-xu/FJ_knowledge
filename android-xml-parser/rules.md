# Android XML Parser - 项目规则配置

> 在此文件中定义你的项目特定规则，让解析器更准确地处理 XML 文件

---

## 📱 应用配置

### arklink（挖掘机）

**包名**: `com.fjdynamics.arklink`

**特殊说明**:
- 页面跳转时可能存在旧页面元素未隐藏的问题，需要人工判断哪些是当前页面的元素
- 例如：账号信息页面 XML 中包含了个别个人中心页面的残留元素
- 如果用户没有说明这是哪哥界面的xml，可以先根据界面标题和界面元素推断
- 对于手机号，邮箱，昵称，文件名字，不应该将text直接写成xml中的数据，需要考虑切换账号，或者更改文件名等情况

---

## 🎯 必须保存的元素

以下元素在**任何页面**都必须保存：

### 基础元素
- ✅ **返回按钮** - `resource-id` 包含 "back"
- ✅ **页面标题** - 用于断言验证当前页面

### 功能按钮关键词
```
submit, confirm, cancel, close, save, delete, remove,
add, create, edit, modify, search, refresh, menu,
share, favorite, setting, profile, notification,
next, previous, logout, login
```

### 中文关键词
```
返回、保存、取消、确定、提交、删除、添加、
编辑、修改、搜索、退出、登录、注册
```

---

## ❌ 应该忽略的元素

以下元素通常应该忽略：

### 无意义的 ID
```
- id/view12345 (纯数字)
- id/icon1, id/btn (过于通用)
- id/line, id/space (仅布局用)
```

### 特殊 Class
```
- android.view.View (纯布局视图)
- android.widget.Space (间距占位)
```

---

## 🔍 需要询问用户的情况

遇到以下情况时，**必须向用户确认**：

1. **ID 无意义的可点击元素**
   ```
   示例询问：
   发现一个可点击元素：
   - resource-id: com.app:id/iv_right
   - 位置：页面右上角
   - class: ImageView
   - 无文本描述
   请问这个按钮的功能是什么？是否需要保存？
   ```

2. **可能的页面残留元素**
   - 检测到多个 window-id
   - 发现多套相似的结构（如多个标题栏）

3. **功能不明确的按钮**

---

## 📝 命名规则

### 页面节点
```
格式: {app_id}_{功能英文}_page
示例:
- arklink_account_info_page
- arklink_setting_page
```

### 元素节点
```
格式: {页面简称}_{功能英文}_element
示例:
- account_info_nickname_display
- edit_dialog_save
```

---

## 💾 重要字段说明

### meta.description 必须包含

**对于输入框**:
```
备注：输入框为空时显示hint提示'xxx'，
最大长度限制为N个字符
```

**用于验证的显示元素**:
```
重要：修改后需要读取此元素的text属性
验证修改是否成功
```

**对话框元素**:
```
保存后需要验证xxx元素的text是否更新
```

---

## 🛠️ 特殊情况处理

### 对话框/弹窗
- 父节点应该是触发该对话框的元素
- 必须包含取消和确定按钮

### 列表项
- 只保存一个代表元素
- 不需要保存所有重复项

---

## ➕ 添加新应用规则

复制以下模板，在"应用配置"部分添加你的应用：

```markdown
### 你的应用名称

**包名**: `com.yourapp.package`

**特殊说明**:
- 特殊情况1
- 特殊情况2
```

---

## 📌 示例规则条目

### 示例1：昵称验证元素
```json
{
  "id": "account_info_nickname_display",
  "meta": {
    "description": "昵称显示文本，初始值为'--'。
    重要：修改昵称后需要读取此元素的text属性验证修改是否成功"
  }
}
```

### 示例2：输入框元素
```json
{
  "id": "edit_dialog_input_field",
  "meta": {
    "description": "昵称输入框，备注：输入框为空时显示
    hint提示'姓名不能为空'，最大长度限制为30个字符"
  }
}
```