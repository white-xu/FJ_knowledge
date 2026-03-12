# .refactoring/knowledge 知识库

本目录存放项目重构与业务梳理形成的知识文档，便于后续维护与修改。

## 模块目录结构

按 `arklink-project-spec.json` 中的模块划分，各模块知识库位于 `modules/{moduleId}/` 下：

| 模块 | 说明 | 知识库 |
|------|------|--------|
| [account](./modules/account/) | 登录注册中心 | [README](./modules/account/README.md) |
| [project](./modules/project/) | 项目管理中心 | [README](./modules/project/README.md) |
| [rtk_config](./modules/rtk_config/) | RTK配置 | [README](./modules/rtk_config/README.md) |
| [layer_settings](./modules/layer_settings/) | 图层与环境设置 | [README](./modules/layer_settings/README.md) |
| [machine_calibration](./modules/machine_calibration/) | 机械管理与校准 | [README](./modules/machine_calibration/README.md) |
| [peripheral](./modules/peripheral/) | 外设与传感管理 | [README](./modules/peripheral/README.md) |
| [device_info](./modules/device_info/) | 设备信息与维护 | [README](./modules/device_info/README.md) |
| [ui_settings](./modules/ui_settings/) | 界面与视觉设置 | [README](./modules/ui_settings/README.md) |
| [general_settings](./modules/general_settings/) | 通用系统设置 | [README](./modules/general_settings/README.md) |
| [help](./modules/help/) | 帮助与调试中心 | [README](./modules/help/README.md) |
| [work](./modules/work/) | 核心作业面板 | [README](./modules/work/README.md) |
| [algo_excavator](./modules/algo_excavator/) | 挖机算法模块 | [README](./modules/algo_excavator/README.md) |
| [algo_grader](./modules/algo_grader/) | 平地机算法模块 | [README](./modules/algo_grader/README.md) |
| [algo_bulldozer](./modules/algo_bulldozer/) | 推土机算法模块 | [README](./modules/algo_bulldozer/README.md) |
| [algo_obstacle_avoidance](./modules/algo_obstacle_avoidance/) | 避障算法子系统 | [README](./modules/algo_obstacle_avoidance/README.md) |

## 已补充知识库的模块

- **account**：登录桥接业务（LoginCache、AccountProvider、ACache 路径等）

## 排障标签

排障时可按 `Logger` 类别、类名、关键词过滤 logcat，详见 [troubleshooting-tags.md](./troubleshooting-tags.md)。

## 使用说明

- 新增或修改某模块逻辑时，优先查阅对应 `modules/{moduleId}/` 下的知识库
- 各模块目录下的 `README.md` 为入口，可链接到该模块的详细文档
- 待补充模块可在其 `README.md` 中逐步添加架构说明、关键文件、数据流等
