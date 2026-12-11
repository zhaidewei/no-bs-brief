---
name: unspool
description: "Use when the user explicitly asks to \"unspool\" or \"展卷\", or invokes the skill by name ($unspool in Codex, /unspool in Claude Code): arrange the material into a list, discuss one point at a time, and move on only after confirmation; when there are many points, save a progress document first."
---

# Unspool (展卷)

## Contract

- **Trigger:** explicit invocation by the user only; ordinary reading, questions, or reviews do not enable it.
- **Output:** conclusions from the point-by-point discussion, open items, and resumable progress.
- **Rules:** one point at a time, advance after the user confirms; save long discussions to a file first.
- **Authority:** may maintain a progress document where the task allows; conclusions from the discussion do not expand execution authority.

## Steps

1. Build an ordered list around the user's goal, merge duplicates, and state the scope and the number of points.
2. With more than 5 points, or when the discussion is expected to be long, save a progress document before starting; reuse an existing one if there is one. Record the list, each point's conclusion, open questions, and the current position.
3. Present only one point per turn, labeled "N of M", and stop when done. Follow-up questions or objections stay on the current point.
4. Advance only after the user accepts or explicitly says "continue" or "next"; "continue" only permits moving on; it does not mean the user agrees, and open items are kept. Skip or reorder when the user asks.
5. When there is a document, update the matching entry and the current position before advancing; update by number instead of appending duplicates.
6. After context compaction, read the document first and resume from the recorded position; if records are missing or the material has changed, recheck the affected points instead of guessing earlier conclusions.
7. When everything is covered, briefly summarize conclusions and open items, and update the progress document.
