---
name: 6-code-commit
description: 按 R2112 V10F 项目约定，将接口板与算法板相关代码提交到对应代码仓，包括拉取最新代码、添加修改、按规范提交并推送到指定分支。
---

# 代码上库说明

本文档说明 R2112 V10F 版本中，接口板与算法板代码上库的标准操作流程。

## 提交说明

- `git commit` 提交信息格式：

```bash
[R2112] V10F，需求编号-需求描述
```

- 其中 `需求编号-需求描述` 取自传入的 `WORKFLOW/MODIFY/需求编号-需求描述.md` 文件名。
- 示例：

```text
C.4.g-支持算法板安全关机功能
```

## 1. 接口板

- 代码仓：`ssh://git@git.fjdynamics.com:19022/loeLi/r2112_receiver_2.0.git`
- 分支：`master`

操作步骤：

1. 进入代码目录：

```bash
cd code/SC206E/r2112_receiver_2.0
```

2. 回退版本文件修改：

```bash
git checkout -- quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/version
```

3. 更新最新代码：

```bash
git pull
```

密码：`Li&Lin4$`

说明：如果 `git pull` 执行失败，则结束本次操作。

4. 添加本次修改的文件：

```bash
git add <本次修改文件>
```

5. 提交代码：

```bash
git commit -m "[R2112] V10F，需求编号-需求描述"
```

6. 推送代码：

```bash
git push origin master
```

## 2. 算法板 `ioservice`

- 代码仓：`ssh://git@git.fjdynamics.com:19022/fjst_linux/io_services.git`
- 分支：`r2112_v10f_dev`

操作步骤：

1. 进入代码目录：

```bash
cd code/RK3588/io_services
```

2. 更新最新代码：

```bash
git pull
```

3. 添加本次修改的文件：

```bash
git add <本次修改文件>
```

4. 提交代码：

```bash
git commit -m "[R2112] V10F，需求编号-需求描述"
```

5. 推送代码：

```bash
git push origin r2112_v10f_dev
```

## 3. 算法板 `rootfs`

- 代码仓：`ssh://git@git.fjdynamics.com:19022/fjst_linux/rootfs_data.git`
- 分支：`r2112_v10f_dev`

操作步骤：

1. 进入代码目录：

```bash
cd code/RK3588/rootfs_data
```

2. 更新最新代码：

```bash
git pull
```

3. 添加本次修改的文件：

```bash
git add <本次修改文件>
```

4. 提交代码：

```bash
git commit -m "[R2112] V10F，需求编号-需求描述"
```

5. 推送代码：

```bash
git push origin r2112_v10f_dev
```
