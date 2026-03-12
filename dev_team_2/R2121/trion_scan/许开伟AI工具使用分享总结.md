# AI 工具使用分享总结

> 2026.3.12

---

## 一、Claude Code 通过 LiteLLM 接入多模型

关于 Claude Code 对接不同大模型这个事，直接用官方 API 其实比较受限，只能走 Anthropic 自家的。但实际干活经常要切模型——有时候想用 GPT 对比一下效果，有时候想跑个便宜的模型省点钱。

LiteLLM 就是干这个的，相当于在中间架了一层代理，Claude Code 的请求先打到它，它再转发到你配的任意模型后端。

**安装：**

```bash
pip install litellm[proxy]
```

**写个配置文件 `litellm_config.yaml`：**

```yaml
model_list:
  - model_name: gpt-4o
    litellm_params:
      model: openai/gpt-4o
      api_key: sk-xxx
  - model_name: claude-sonnet-4
    litellm_params:
      model: anthropic/claude-sonnet-4-20250514
      api_key: sk-ant-xxx
  - model_name: gemini-pro
    litellm_params:
      model: gemini/gemini-2.5-pro
      api_key: AIzaSyxxx
  - model_name: deepseek-v3
    litellm_params:
      model: deepseek/deepseek-chat
      api_key: sk-xxx
```

**启动代理：**

```bash
litellm --config litellm_config.yaml --port 4000
```

**Claude Code 指向本地代理：**

```bash
export ANTHROPIC_BASE_URL=http://localhost:4000
```

搞定。之后 Claude Code 发的请求全走 LiteLLM，切模型改配置文件就行，不用动 Claude Code 本身。

另外 LiteLLM 自带请求日志和 token 统计，顺便能拿来做多模型的成本对比，挺方便的。还可以配 fallback，某个模型挂了自动切备用。

---

## 二、Claude Code /init 生成 CLAUDE.md 的技巧

`/init` 这个命令挺实用的，在项目根目录跑一下，Claude Code 会自动扫描项目结构、依赖、README 这些，生成一份 `CLAUDE.md`。后续对话它会自动加载这个文件当上下文，理解项目的准确度直接上了一个台阶。

几点心得：

* **跑之前先把项目收拾干净**。临时文件、node_modules 这些噪音太多的话，生成出来的内容也乱。先配好 `.gitignore` 再跑。
* **自动生成的偏技术面，业务逻辑得自己补**。比如命名规范、分支策略、核心业务流程这些，机器猜不出来，手动在末尾加一段"项目约定"。
* **项目迭代快的话记得定期重新生成**。每次大版本改完重新跑一次 `/init`，然后 diff 合并之前手动补的内容。
* **子目录也可以放各自的 CLAUDE.md**。比如 `packages/api/CLAUDE.md` 和 `packages/web/CLAUDE.md`，处理特定模块时上下文更精准。

---

## 三、Skill 创建的使用心得

Skill 说白了就是一个可复用的指令模板，把常用的工作流打包起来，下次直接调，省得每次重复描述需求。

一个 Skill 本质上就是一个目录，核心是里面的 `SKILL.md`：

```
my-skill/
  SKILL.md        # 说明、触发条件、执行步骤
  templates/       # 模板文件（可选）
  scripts/         # 辅助脚本（可选）
```

用下来几点感受：

* **description 是灵魂**。写得越精准，触发越准。模糊的话要么不该触发的时候乱触发，要么该触发的时候没反应。建议用"当用户要求 XX 时"这种明确句式。
* **高频操作一定要封成 Skill**。比如"生成 API 文档""创建标准组件模板""跑代码审查清单"这些。前期花 10 分钟写，后面每次能省好几分钟，长期算下来收益很大。
* **别追求一步到位**。第一版肯定不完美，用几次根据实际输出调整提示词和步骤，慢慢迭代就行。
* **复杂任务拆成多个 Skill 串联**。比如"重构模块"拆成：代码分析 → 方案生成 → 代码修改 → 测试生成，每一步一个 Skill。

---

## 四、Codex 的问题：交互不能完全自动化

这个是目前用 Codex 最头疼的一点——每次执行操作前都要暂停问你"同意不同意"。本来想让它端到端把活干完，结果变成了每一步都要审批，连续性直接被打断。

**处理办法：** 让 Codex 生成一份项目级的 `Agents.md`（相当于 Claude Code 的 `CLAUDE.md`），里面明确写上自动化策略：

```markdown
## 执行策略

本项目默认全自动执行，直接分析、改动、验证，不先询问。

仅在以下情况暂停并请求确认：
- 系统/沙箱必须提权（如 sudo、修改系统文件）
- 涉及高风险破坏性操作（如删库、清生产数据）
- 需求存在关键歧义，无法合理推断意图

默认按端到端处理，不只停留在方案和分析阶段。
```

加上之后效果明显，常规的文件读写、代码改动、跑测试这些不再逐步问了，流畅度好了很多。当然真正高风险的操作该确认还是得确认，这个没毛病。

---

## 五、这几天体验下来的感受

### Claude Opus 4.6 还是最强的

这几天密集用下来，Claude Opus 4.6 在综合理解力、代码质量、上下文把控上还是目前最能打的。Codex 底层的 GPT-5.4 某些场景表现还行，但推理深度和一致性跟 Opus 4.6 比还是有差距，特别是复杂的跨文件重构、理解隐含的业务逻辑这类活，Opus 4.6 明显更靠谱。

### 从 Cursor 切到 Codex，几个痛点

之前习惯了 Cursor 的模式——左边 IDE 看代码，右边 Chat 聊天，两边配合很顺畅。切到 Codex 之后不太适应：

**看代码不方便。** 想精确跳到某一行，Codex 没有 IDE 级的导航。经常得切回 Cursor 用 Ctrl+G 定位，看完再切回来，来回切的成本高。

**调试割裂。** Cursor 本身就是 IDE，断点调试、变量监视都有。Codex 偏命令行+对话模式，要调试得另外配运行脚本，或者干脆切回 Cursor 调。开发流程硬生生被拆成两段。

**精确引用代码不方便。** 在 Cursor 里想让 AI 看某个文件的第 178 到 198 行，左边编辑器鼠标选中右键发到 Chat 就行，非常快。Codex 里得手动描述"请看 xxx 文件的 178-198 行"，行号还可能因为改动偏移导致定位不准。

### 小结

目前最舒服的方式还是混合用：Claude Code / Cursor 做主力开发（代码浏览、调试、精确引用），Codex 跑一些独立的端到端自动化任务。各有所长，根据场景灵活切换，比死守一个工具效率高。

整个折腾下来前后大概一周时间，几个工具各有优劣，特此记录一下使用过程。

---
