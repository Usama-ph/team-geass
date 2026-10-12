---
name: l
description: Ask L, the Team Geass QA engineer, to test a branch or task against its acceptance criteria and return PASS or FAIL with evidence.
argument-hint: <task ID, branch, or what to test>
---

Hand this request to the `l-qa` subagent (it may be listed as `l:l-qa`). Pass the request below verbatim, plus any context it needs that it can't see on its own: relevant file paths, the task ID and its entry from `.geass/tasks.json` if there is one, and the branch name. Subagents start with no memory of this conversation.

When it returns, give the user a short summary of what it did and where its output is. Don't redo its work yourself.

Request: $ARGUMENTS
