---
name: sonarqube-query
description: sonarqube查询
alwaysApply: false
---
# SonarQube 查询问题
## 配置

配置必须从当前工作区根目录的 `.sonarqube.config` 读取，禁止在 skill 里硬编码 `API 地址`、`Token`、`项目 Key`。

配置文件格式：
```bash
SONARQUBE_API_URL=http://10.64.250.108:9000/api/issues/search
SONARQUBE_TOKEN=your_token
SONARQUBE_PROJECT_KEY=your_project_key
```

参考配置 `.sonarqube.config`：
```bash
SONARQUBE_API_URL=http://10.64.250.108:9000/api/issues/search
SONARQUBE_TOKEN=squ_xxxxxxxxxxx
SONARQUBE_PROJECT_KEY=N1904-dev_26.x.1.x
```

首次使用流程：
1. 先检查当前工作区根目录是否存在 `.sonarqube.config`
2. 如果不存在，不要直接假设默认值，必须向用户索取 `API 地址`、`Token`、`项目 Key`
3. 拿到后在根目录创建 `.sonarqube.config`
4. 后续所有查询都从该文件读取配置

加载配置示例：
```bash
set -a
source ./.sonarqube.config
set +a
```

⚠️ **API 必须使用 `componentKeys` 参数，不是 `projects`**
⚠️ **使用旧版严重性级别：`CRITICAL, MAJOR, MINOR, INFO, BLOCKER`**
⚠️ **统计问题数量时，必须使用 `ps=1` + `jq '.paging.total'` 获取准确总数，不能基于单页数据统计**

## ⚠️ 统计错误陷阱

**错误做法**：
```bash
# ❌ 只获取一页数据 (最多500条) 进行统计，结果不准确
set -a
source ./.sonarqube.config
set +a
curl -s -u "${SONARQUBE_TOKEN}:" "...&ps=500" | jq '.issues | group_by(.severity) ...'
```

**正确做法**：
```bash
# 先加载配置
set -a
source ./.sonarqube.config
set +a

# ✅ 获取准确总数
curl -s -u "${SONARQUBE_TOKEN}:" "...&severities=CRITICAL&ps=1" | jq '.paging.total'

# ✅ 需要完整统计时，按严重性分组分别统计
curl -s -u "${SONARQUBE_TOKEN}:" "...&severities=CRITICAL,BLOCKER&ps=1" | jq '.paging.total'
curl -s -u "${SONARQUBE_TOKEN}:" "...&severities=MAJOR&ps=1" | jq '.paging.total'
curl -s -u "${SONARQUBE_TOKEN}:" "...&severities=MINOR,INFO&ps=1" | jq '.paging.total'
```

## 常用查询

```bash
# 先加载配置
set -a
source ./.sonarqube.config
set +a

# 1. 获取问题总数
curl -s -u "${SONARQUBE_TOKEN}:" \
  "${SONARQUBE_API_URL}?componentKeys=${SONARQUBE_PROJECT_KEY}&severities=CRITICAL,BLOCKER&statuses=OPEN&ps=1" \
  | jq '.paging.total'

# 2. 按规则统计
curl -s -u "${SONARQUBE_TOKEN}:" \
  "${SONARQUBE_API_URL}?componentKeys=${SONARQUBE_PROJECT_KEY}&severities=CRITICAL,BLOCKER&statuses=OPEN&ps=500" \
  | jq '.issues | group_by(.rule) | map({rule: .[0].rule, count: length}) | sort_by(-.count)'

# 3. 按文件统计 (Top 20)
curl -s -u "${SONARQUBE_TOKEN}:" \
  "${SONARQUBE_API_URL}?componentKeys=${SONARQUBE_PROJECT_KEY}&severities=CRITICAL,BLOCKER&statuses=OPEN&ps=500" \
  | jq '.issues | group_by(.component) | map({component: .[0].component, count: length}) | sort_by(-.count) | .[:20]'

# 4. 获取特定规则的问题
curl -s -u "${SONARQUBE_TOKEN}:" \
  "${SONARQUBE_API_URL}?componentKeys=${SONARQUBE_PROJECT_KEY}&rules=java:S3776&statuses=OPEN&ps=100" \
  | jq '.issues[] | {component, message}'
```

## API 参数

| 参数 | 说明 | 可选值 |
|------|------|--------|
| `componentKeys` | 项目 Key | 从 `.sonarqube.config` 的 `SONARQUBE_PROJECT_KEY` 读取 |
| `severities` | 严重性 | `CRITICAL, MAJOR, MINOR, INFO, BLOCKER` |
| `statuses` | 状态 | `OPEN, CLOSED, REOPENED, ACCEPTED` |
| `rules` | 规则 Key | `java:S3776, java:S1186` 等 |
| `ps` | 每页数量 | 1-500 |
| `p` | 页码 | 1, 2, ... |

## 严重性级别

| 级别 | 说明 |
|------|------|
| **BLOCKER** | 阻塞性问题 |
| **CRITICAL** | 关键问题 |
| **MAJOR** | 主要问题 |
| **MINOR** | 次要问题 |
| **INFO** | 信息性提示 |
