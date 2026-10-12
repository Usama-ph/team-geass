---
name: erwin
description: Ask Erwin, the Team Geass planner, to break a project or feature into small ordered tasks with acceptance criteria. Writes .geass/plan.md and .geass/tasks.json.
argument-hint: <project brief or feature to plan>
---

Hand this request to the `erwin-planner` subagent (it may be listed as `erwin:erwin-planner`). Pass the request below verbatim, plus any context it needs that it can't see on its own: relevant file paths, the task ID and its entry from `.geass/tasks.json` if there is one, and the branch name. Subagents start with no memory of this conversation.

When it returns, give the user a short summary of what it did and where its output is. Don't redo its work yourself.

Request: $ARGUMENTS
