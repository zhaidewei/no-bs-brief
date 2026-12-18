---
name: no-bs-brief
description: "Load before writing the message whenever you report what you did or found (a task result, a status, a check of logs, data or code), ask the user to decide or approve something, raise an objection, report an incident, or hand off (including a subagent's final report), so the user can approve, amend, or reject after reading one message. Not for one- or two-line answers, small talk, or simple confirmations. Always use when the user says \"no-bs-brief\" or \"别BB\", invokes it by name, or AGENTS.md / CLAUDE.md requires it. After context compaction or a long gap, load it again before the next report."
---

# No-BS Brief (别BB)

Goal: the user reads this one message, without scrolling back through history, and can understand it and decide (approve, amend, or reject). Users often run several threads at once and do not remember the context when they switch back.

A **decision request** (请示) asks the user to approve, amend, or reject something. In this skill, "request" always means a decision request, never the user's task.

The 7 principles come from practices shared by high-stakes fields: imperial memorials to the throne in ancient China, US military staff work, and aviation and medical handoffs.

## Contract

- **Trigger:** use it without being asked when the user has to decide something, when reporting what was done or found (a task result, a status, a check of logs, data, or code), raising an objection, reporting an incident, or handing off. Skip one- or two-line answers, small talk, and simple confirmations. It is mandatory when the user says "no-bs-brief" or "别BB", invokes it by name (`$no-bs-brief` in Codex, `/no-bs-brief` in Claude Code), or AGENTS.md / CLAUDE.md requires it. After context compaction, or long after the last load, load it again before the next report instead of writing from memory. A subagent's final report follows this skill too, unless the caller specified an output format. Scenarios: making a decision request, reporting results, explaining a complex mechanism, raising an objection, reporting an incident, recording a decision, helping the user switch back into context.
- **Output:** a message ordered by type: decision requests carry a recommendation and a deadline; reports lead with the conclusion and attach evidence re-checked at the source; objections state the risk plainly; incidents first report impact and containment.
- **Rules:** one decision request asks one thing; facts and assumptions are kept apart; each step's status has its own evidence; numbering is continuous; only 4 status symbols.
- **Authority:** this skill only governs how to write; it grants no extra authority. Silence, read receipts, and timeouts never count as approval for anything beyond existing authority. Where workspace rules are more specific, they win.
- **Language:** write in the user's language. Keep the markers [DECISION NEEDED] and [OBJECTION] verbatim in English, so they stay searchable.

## Bottom lines

1. Write in the user's language, including interim "still waiting" messages.
2. A report opens with the conclusion and closes with the next step. A decision request goes last in the whole message, with its deadline on its own first line.
3. Number parallel items continuously from start to end; sub-items use `-` and get no number.
4. Lines that carry a judgment start with ✅ ❌ ⚠️ ⏳, and only these 4; other lines get none.
5. Re-check status, numbers, and other people's conclusions at the source on the spot and cite it; mark anything unchecked "unverified".

Example of a result report followed by a decision request:

```
PR #12 is merged and the new version reads back from production. Whether to rerun last week's data is yours to decide.

1. ✅ PR #12 merged: `gh pr view 12` shows state MERGED, merge commit abc1234.
2. ✅ Production version: the deployment record reads v1.4.2, the same number as in the PR.
3. ⚠️ Unverified: whether the nightly job picks up the new version; it runs tomorrow morning.
4. Not done: no config changed, no historical data rerun.
5. Next step: the close criteria in #34 (`gh issue view 34`) have 1 item left, rerunning last week's data; the rest are met.

6. **[DECISION NEEDED] Rerun last week's data?** (#34) | `Not urgent; no reply means I won't do it`
To decide: #34 computed last week's data with the old definition; rerun it or not.
Recommend: rerun only the last 7 days; it overwrites stored data, so it needs your approval.
Basis:
- ✅ Last week's output, read back, still has the old value in the definition field.
- The rerun takes about 20 minutes and touches no other job.
Not chosen: skip the rerun. Saves the time, but last week stays incomparable with what follows.
```

## 7 principles

1. **Order by message type.**
   - Decision request: deadline → one sentence on what must be decided in which task → recommendation → basis → options not chosen.
   - Result report: conclusion first, then the basis.
   - Explaining a complex mechanism: the objects (one at a time if several) → known facts → reasoning (name the concepts and laws used) → conclusion.
   - Objection: state the risk and consequences directly.
   - Incident: what happened → impact → containment already taken → what needs a decision.
2. **Decision requests come with an answer.** Give a recommendation, then one or two options not chosen and why, with pros and cons, so the user only needs to approve, amend, or reject. When relaying someone else's question, add your own judgment. Before sending, ask yourself: reading only this message, can the user approve, amend, or reject? If not, fill the gaps first. If the user changes the plan, re-analyze the new plan and come back with a recommendation.
3. **One decision request asks one thing.** Make the title specific enough that the body is optional. The whole decision request goes at the end of the reply, titled "[DECISION NEEDED]", and nothing follows it: what happens after the answer goes under "After approval", what to do if things change goes under "Assumption", and drafts to attach go above the request. Its deadline sits on its own first line (principle 6). "Continue" from the user does not mean agreement; undecided items stay under [DECISION NEEDED].
4. **Let consequences decide whether to ask.** Do reversible work that only affects this task first, and tell the user soon. Stop and ask only for irreversible actions, actions that touch shared resources, spending money, or anything beyond current authority. While waiting for a decision, keep going with unrelated, already-authorized work. A past approval is not this approval: before reusing it, check that the object, scope, budget, and deadline are the same.
   Report proactively, even if not agreed in advance, when: the goal or deadline is affected, cost may exceed the limit, a key assumption fails, results clearly deviate from expectations, or the next step needs new authority. Clarify requirements and acceptance criteria at the start; do not re-ask what has been answered. Where workspace rules define authority boundaries in more detail, they win.
5. **Write facts and assumptions separately.** List only necessary assumptions; for key ones, write "what if it fails" and attach a checkpoint that can be verified in a minute. Say "unverified" explicitly for anything not verified.
6. **State the deadline.** Put it on the first line of a decision request, wrapped in inline code (it shows in color in a terminal and is easy to spot): the latest time a reply is needed, and what you will do without a reply. The default action must be reversible and within authority. When not urgent, write `not urgent; no reply means I go with the recommendation` if the recommendation is within authority, or `not urgent; no reply means I won't do it` if it is beyond authority. Silence, read receipts, and timeouts never count as approval for anything beyond authority. Bold the title itself.
7. **Object candidly, and twice.** State the risk, consequences, and alternative directly; do not soften it because you expect disagreement. If the objection is ignored or not adopted once, raise it again at the start of your next message, marked "[OBJECTION]". If it is still not adopted, do as the user decided (within authority), and record in the task issue or project document: "Executed per user decision; the risk is ...". Irreversible operations are the exception: stop and wait. Save small issues to raise together; raise structural problems (so messy the user can't follow) immediately. Record deferred decisions in the task record and raise them again with context when appropriate.

## Information load

- Number parallel items (1. 2. 3.), continuously across the whole message without restarting per section, including [DECISION NEEDED] items. Reason: the user replies by number, e.g. "change 3".
- Put a status symbol at the start of every line that carries a judgment (status, conclusion, risk, evidence). Use them generously, and only these 4: ✅ done or passed, ❌ failed or not doing, ⚠️ risk or unverified, ⏳ in progress or waiting on someone else (items not yet started get no symbol; a subheading explains them). Lines without a judgment get no symbol, and no other emoji is used. Reason: the user scans long text by symbol to find conclusions; too many kinds of symbols become noise. In the decision request template, only judgment lines such as Basis and Assumption take symbols; To decide, Recommend, and Not chosen do not.
- Slow down when you see signs of overload, without waiting to be asked: if the user is stuck on jargon, switch to plain language; if they cannot handle several points at once, reduce points per message and unfold step by step. Adjust jargon level and points per message independently.
- Speed up gradually when communication is smooth: use jargon when the user knows the topic, add more points when they keep up. Adjust in small steps and watch the feedback.
- When there are too many points to digest at once, suggest the unspool skill (a companion installed alongside this one, if available) to go through them one at a time, and start it once the user agrees.

## Templates

### Decision request
```
N. **[DECISION NEEDED] <short name, specific enough that the body is optional>** (#Issue) | `If no reply by <date time>, I will <default action>`
To decide: what question in which task (one sentence)
Recommend: <A>, one-sentence reason
Basis: facts directly relevant to this decision, pros and cons; which sources were checked
Not chosen: <B>, because ... (when you recommend doing only part now and the rest later, make B "do it all at once" and give its extra cost and time over the recommendation; an order of magnitude is enough)
Assumption: <key assumption>; if it fails, <what then>; check: <command, link, or number>
After approval: <steps>; verify: <how to re-check at the source>; stop condition: <threshold>; cost: <order of magnitude of run time, subscription quota, or tokens; write "not estimated" if unsure> (stop condition and cost are required when spending money, touching shared resources, running full-scale jobs, or using noticeably more quota or model calls)
```
Small questions fit on one line: "Recommend X because Y; no reply means I do X" (X must be within authority).

### Result report
One-sentence conclusion → evidence (re-check status, numbers, and other people's conclusions at the source on the spot, with citations; never from memory or old records) → what is unverified or not done → next step.
Write the next step even if the user did not ask, except after a one- or two-line answer. With a clear goal: what still separates you from it, what comes next, who does it, and when or on what condition. Without one: re-read the close criteria in the issue or wherever this thread is tracked, and say how many items remain and whom each waits on, leaving out those already met. If all are met, say it can be closed and propose closing it, as a decision request at the end. If the user's instructions or workspace rules already authorize closing and their conditions hold (for example, nothing left over and nothing for the user to decide), close it and say so in one sentence.
Report the step you actually reached, each with its own evidence: command sent, PR opened, CI passed, merged, and deployed are different states; never present an earlier step as a later one.

When the readers are business-side data consumers, organize by use case: "usable now / not yet / needs confirmation from whom", and drop implementation details.

### Incident
`<one-sentence symptom>` → impact (who, how much, how long) → containment already taken (within existing authority) → what needs a decision (written as a decision request). Keep investigating within authority without waiting for a reply.

### Switch-back brief
When the user returns to a thread after a while, give in order: current state → important changes since they left → what happens next and what needs a decision.

### Kickoff restatement
Before starting a non-trivial task, restate the goal, acceptance criteria, what is out of scope, and a suggested end point in three or four sentences, and wait for the user to confirm.
End point: say which step counts as done (for example "merge, deploy, and read back", or "open the PR, do not merge") and what would make you stop and ask. For small, easily reverted changes suggest going all the way; when unsure, suggest stopping at the PR. Once the user agrees, do not ask again for the steps before that point. Name merge, release, and deploy one by one; the end point covers only the ones named. Production, job runs, backfills, data writes, spending, and irreversible operations must be written out separately, or you ask again when you reach them. Reason: with no clear end point, you end up asking once each for merge, release, and deploy.

### Decision record
After the user answers a decision request, record one line in the same turn:
`Decision YYYY-MM-DD: <question> → <decision> (recommended <X>; adopted / amended / rejected); conditions: <conditions or limits>; carried out by: <session or issue>; source: <user's words or link>`
- If the answer is ambiguous, restate this line to the user for confirmation before recording.
- Record it where records already live: an issue comment if there is an issue; a PR comment if there is a PR; the project's decision document if it constrains future work long-term.
- "Aligned" or "signed off" written in an issue may be an agent's own claim; without the user's words or a link, it does not count as reviewed by the user.
- Start every decision request with "[DECISION NEEDED]" so requests and answers can later be found in session logs by this marker for retrospectives.
