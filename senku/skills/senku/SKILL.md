---
name: senku
description: Ask Senku, the Team Geass full-stack developer, to build, fix or merge a task on its own git branch with unit tests.
argument-hint: <task ID or what to build>
---

Hand this request to the `senku-fullstack` subagent (it may be listed as `senku:senku-fullstack`). Pass the request below verbatim, plus any context it needs that it can't see on its own: relevant file paths, the task ID and its entry from `.geass/tasks.json` if there is one, and the branch name. Subagents start with no memory of this conversation.

When it returns, give the user a short summary of what it did and where its output is. Don't redo its work yourself.

Request: $ARGUMENTS
