# 别BB（no-bs-brief）

[English](README.md) | [简体中文](README.zh-CN.md)

一个规定 AI Agent 怎么向你请示、汇报、提异议的 Skill：让你只看一条消息，不翻聊天记录，就能批、改或驳。

## 问题

同时让 Agent 推进好几件事时，切回来常常不记得上下文。Agent 的消息又常有这些毛病：

1. 结论埋在一大段过程后面。
2. 只抛问题不给推荐，你还得自己补功课。
3. 一条消息里问好几件事，你回复时说不清在答哪个。
4. 把没核实的说成事实，把“命令发出了”说成“做完了”。

## 做法

7 条原则，来自古代奏报、美军参谋业务（Completed Staff Work、BLUF）、航空和医疗交班等高风险领域的共同做法：

1. 按消息类型排顺序：请示、汇报、解释、异议、异常各有固定顺序。
2. 请示带答案：给推荐和没选的方案，你只需批、改或驳。
3. 一条请示只问一件事。
4. 按后果决定问不问：能撤回的先做再告知，不可逆、花钱、超授权的才停下问。
5. 事实和假设分开写。
6. 写明时限和不回复时的默认动作。
7. 异议坦率说，被略过就再说一次。

另外规定了连续编号（方便你回复“3 改一下”）和 4 个状态符号（✅ ❌ ⚠️ ⏳），并附请示、汇报、异常等模板。请示开头标 [DECISION NEEDED]，异议标 [OBJECTION]。

同仓库还有 **展卷（unspool）**：要讨论的点太多时，一次只讲一个，你确认后再推进，长讨论会存进度文档。别BB 在信息量过大时会转用它。

## 安装

```bash
git clone https://github.com/zhaidewei/no-bs-brief.git
cd no-bs-brief
./scripts/install.sh both
```

将 `both` 换成 `codex` 或 `claude` 可以只安装到一个工具。会同时安装 `no-bs-brief` 和 `unspool`；脚本不会覆盖既有安装。要更新时，先删掉 skills 目录下旧的 `no-bs-brief` 和 `unspool`，拉取最新代码后重新运行。

## 使用

两个 Skill 都只在明确点名时启用：你点名，或 `CLAUDE.md` / `AGENTS.md` 里的规则点名。可以直接说“别BB”或“展卷”。（`agents/openai.yaml` 里的 `allow_implicit_invocation: false` 只对 Codex 生效；Claude Code 靠 skill 的 description 限制触发。）

Claude Code：

```text
/no-bs-brief 汇报一下刚才的部署结果
```

Codex：

```text
用 $no-bs-brief 写这条请示
```

想让 Agent 每次请示、汇报都按这个写，可以在 `CLAUDE.md` 或 `AGENTS.md` 里加一句：

```text
请示、汇报结果、提异议或交接前，先加载 skill `no-bs-brief`，按它写。
```

Skill 正文是英文，用中文对话时 Agent 照样用中文回复；只有 [DECISION NEEDED]、[OBJECTION] 两个标记固定用英文，方便事后搜索。

完整规则见 [`skills/no-bs-brief/SKILL.md`](skills/no-bs-brief/SKILL.md) 和 [`skills/unspool/SKILL.md`](skills/unspool/SKILL.md)。

## License

[MIT](LICENSE)
