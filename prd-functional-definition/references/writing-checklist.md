# Writing Checklist

Use this checklist before delivering the document.

## Template compliance
- Does the output keep sections `1` through `7` in the same order?
- Does section `4` include both `4.1 主流程` and `4.2 关键场景`?
- Does section `4.2` use the scenario table with 正常使用 / 异常情况 / 边界情况?

## Detail preservation
- Did you build a capability/module inventory before writing?
- Does every meaningful module or branch from the source appear somewhere in the final document?
- Are option lists, parameter tables, defaults, ranges, units, and constraints preserved when the source provides them?
- Are online/offline, activation/non-activation, new/edit/history, and mutual exclusion branches preserved when the source provides them?
- Did you avoid collapsing module-level rules into a short summary?

## Content completeness
- Is `功能名称 / 适用对象 / 使用场景` filled?
- Is the current problem, business impact, and urgency explained?
- Is business value addressed, or explicitly marked as `待确认` if absent?
- Are business rules, conflict rules, state changes, and前后依赖关系 written?
- Are failure, midway exit, duplicate operation, and empty/extreme data handled?
- Are acceptance criteria testable?

## Style
- Is the document Markdown only?
- Is the language business-facing and free of technical implementation?
- Are unknown items written as `待确认` instead of guessed rules?