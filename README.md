# No-BS Brief (别BB)

[English](README.md) | [简体中文](README.zh-CN.md)

A skill that tells AI agents how to ask you for decisions, report results, and raise objections, so you can approve, amend, or reject after reading a single message, without scrolling back through the chat.

<sub><em>Bié BB</em> (别BB) is Chinese internet slang for "cut the crap" — roughly "no BS".</sub>

## The problem

When agents push several threads for you at once, you often forget the context by the time you switch back. Agent messages also tend to:

1. Bury the conclusion under a long account of the process.
2. Ask a question without a recommendation, leaving you to do the homework.
3. Ask several things in one message, so your reply is ambiguous.
4. Present unverified claims as facts, or "command sent" as "done".

## How it works

7 principles, drawn from practices shared by high-stakes fields: imperial memorials to the throne in ancient China, US military staff work (Completed Staff Work, BLUF), and aviation and medical handoffs:

1. Order by message type: requests, reports, explanations, objections, and incidents each have a fixed order.
2. Requests come with an answer: a recommendation plus the options not chosen, so you only approve, amend, or reject.
3. One request asks one thing.
4. Let consequences decide whether to ask: do reversible work first and report; stop only for irreversible, costly, or out-of-authority actions.
5. Write facts and assumptions separately.
6. State the deadline and the default action if you don't reply.
7. Object candidly, and raise it again if skipped.

It also prescribes continuous numbering (so you can reply "change 3") and only 4 status symbols (✅ ❌ ⚠️ ⏳), with templates for requests, reports, incidents, and more.

This repository also includes **Unspool (展卷)**: when there are too many points to discuss, go through them one at a time and advance only after you confirm; long discussions are saved to a progress document. No-BS Brief hands off to it when a message would carry too much.

## Install

```bash
git clone https://github.com/zhaidewei/no-bs-brief.git
cd no-bs-brief
./scripts/install.sh both
```

Replace `both` with `codex` or `claude` to install for one tool only. It installs both `no-bs-brief` and `unspool`, and never overwrites an existing installation.

## Usage

Both skills are enabled only when named explicitly.

Claude Code:

```text
/no-bs-brief report the result of the deployment
```

Codex:

```text
Use $no-bs-brief to write this request
```

To make the agent follow it for every request and report, add a line to `CLAUDE.md` or `AGENTS.md`:

```text
Before asking for a decision, reporting results, raising an objection, or handing off, load the skill `no-bs-brief` and follow it.
```

The skills are written in English and work in any language; they follow the language you use with the agent.

Full rules: [`skills/no-bs-brief/SKILL.md`](skills/no-bs-brief/SKILL.md) and [`skills/unspool/SKILL.md`](skills/unspool/SKILL.md).

## License

[MIT](LICENSE)
