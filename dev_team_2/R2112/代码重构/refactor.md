---
name: sonar-issues5-refactor-workflow
description: Processes sonar_issues5.txt and fixes listed issues one by one with behavior-preserving refactors. Use when the user asks to continue/finish Sonar cognitive-complexity cleanup, batch refactor by issue list, or requests “逐条处理 sonar_issues5”.
---

# Sonar Issues5 逐条重构工作流

## 适用场景

- 用户要求按 `sonar_issues5.txt` 持续处理问题（例如“继续”“下一批”“逐条处理”）。
- 目标是消除 Sonar 列表中的复杂度与规则问题，同时不改变业务逻辑。

## 输入与定位

1. 优先读取问题清单：`e:/versionData/sonar/sonar_issues5.txt`。
2. 从清单提取待处理项：
   - 文件路径（可能是简写）
   - 规则描述（如 S3776、常量复用、静态访问等）
   - 影响位置（若有）
3. 将简写路径映射到仓库真实文件，再开始编辑。

## 执行原则（必须遵守）

- 只做“行为等价”重构：抽方法、拆分分支、合并重复逻辑、替换重复常量引用。
- 不允许改变业务语义、边界条件、线程语义、异常处理语义。
- WFS/LiDAR/导入导出等敏感模块，优先采用最小改动策略。
- 每次只做小批量（1-3 个文件）并立刻校验，避免大面积回归。

## 单条问题处理步骤

1. **定位问题方法/代码段**
   - 找到对应文件与目标方法。
   - 识别复杂度来源：深层嵌套、长 `if-else` 链、重复判空、回调内大段逻辑。

2. **选择低风险重构方式**
   - 提取守卫判断：`if (!check) return;`
   - 提取分支处理器：`handleXxx(...)`
   - 提取数据构建器：`buildXxx(...)`
   - 提取公共动作：`notifyXxx(...)`、`setXxx(...)`
   - 常量规则问题：复用已定义常量，避免重复字面量。

3. **实施修改**
   - 保持原参数、返回值与调用顺序语义一致。
   - 不引入无关优化，不顺手改业务逻辑。

4. **立即校验**
   - 对已改文件执行 lint/诊断检查。
   - 如出现新告警，优先当场修复。

5. **结果记录**
   - 记录本批已处理文件与改动点。
   - 标记尚未完成的清单项，进入下一批。

## 批处理节奏

- 循环执行“读取清单 → 选下一批 → 修改 → 校验 → 汇报”。
- 用户未要求停止时持续推进，不反复询问确认。
- 若遇到高风险逻辑差异疑虑，先停在该点并说明风险后再继续其他项。

## 交付与完成标准

- 日常汇报：给出“本批处理文件 + 关键拆分点 + 校验结果”。
- 最终完成以“重新 Sonar 扫描结果”作为唯一准绳：
  - 清单项全部消失或降到目标阈值
  - 无新增编译/lint 问题

## 输出模板（每批）

- 已处理文件：`a.java`、`b.java`
- 主要重构：提取了 `handleXxx` / `buildXxx` / `checkXxx`
- 规则修复：`S3776` 或其他规则
- 校验结果：`No linter errors found`
- 下一批目标：`xxx.java`、`yyy.java`
