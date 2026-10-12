# Team Geass

A team of four Claude Code agents that plans, builds and tests a software project from a single brief. Each member is its own plugin, and this repo is the marketplace that serves them.

| Plugin | Agent | Role | From |
|---|---|---|---|
| [`lelouch`](lelouch/) | `lelouch-orchestrator` + `/geass` | Orchestrator: runs the pipeline and decides who moves next | Code Geass |
| [`erwin`](erwin/) | `erwin-planner` | Planner: breaks the brief into small tasks with acceptance criteria | Attack on Titan |
| [`senku`](senku/) | `senku-fullstack` | Full-stack developer: builds each task on its own branch | Dr. Stone |
| [`l`](l/) | `l-qa` | QA: tests each task and returns PASS or FAIL with evidence | Death Note |

An interactive 3D view of the pipeline is in [`docs/team-geass.html`](docs/team-geass.html).

## How it works

```
you ──brief──▶ Lelouch ──▶ Erwin ──▶ plan.md + tasks.json ──▶ you approve
                  │
                  └─ for each task, in dependency order:
                       Senku builds on geass/T1 ──▶ L tests
                         ▲                            │
                         └──── FAIL (max 3 retries) ──┤
                                                      └── PASS ──▶ Senku merges to main
```

The agents hand work to each other through files in the target project's `.geass/` folder:

```
.geass/brief.md            the brief
.geass/plan.md             stack, architecture, risks
.geass/tasks.json          tasks, dependencies, acceptance criteria
.geass/reports/T1-build.md what Senku built
.geass/reports/T1-qa.md    L's verdict
```

Each agent has only the tools it needs. Erwin and L can't edit application code, and L can't grade its own homework: it may add tests but never touch the code under test.

## Install as plugins

In any Claude Code session:

```
/plugin marketplace add Usama-ph/team-geass
/plugin install lelouch@team-geass
/plugin install erwin@team-geass
/plugin install senku@team-geass
/plugin install l@team-geass
```

Or from a terminal:

```bash
claude plugin marketplace add Usama-ph/team-geass
claude plugin install lelouch@team-geass
```

Install any member on its own (for example just `l` for a QA reviewer). Lelouch needs the other three to run the full pipeline and will tell you which one is missing.

The repo is private, so the machine adding the marketplace needs GitHub access to it (for example via `gh auth login`).

Update later with `/plugin marketplace update team-geass`.

## Run

In a Claude Code session opened in the project folder:

```
/geass Build a grocery delivery app with product catalog, cart, checkout and order tracking
```

With the plugin installed the command may also appear as `/lelouch:geass`.

Lelouch asks up to 3 clarifying questions, shows you Erwin's plan for approval, then builds and tests task by task. It stops and asks you if a task fails QA three times.

Each member also has its own command, so you can use one without running the whole pipeline:

| Command | Does |
|---|---|
| `/erwin <brief>` | Plan a project or feature into tasks |
| `/senku <task>` | Build, fix or merge one task |
| `/l <task or branch>` | Test it and get PASS or FAIL |

These may also appear with the plugin prefix (`/erwin:erwin`, `/senku:senku`, `/l:l`). You can also just ask, for example "have l-qa test the current branch".

## Manual install (no plugins)

`install.ps1` (Windows) or `install.sh` (macOS/Linux) copy the agents and the `/geass` skill straight into `~/.claude`, or into a project's `.claude` folder if you pass its path. Don't use this together with the plugins, or every agent shows up twice.

## Tips

- Add `.geass/` to your project's `.gitignore` if you don't want the plans and reports committed.
- Senku never pushes to a remote unless Lelouch tells it to.
- Edit the agent files to match your stack: test commands, preferred libraries, branch naming. Bump `version` in the plugin's `.claude-plugin/plugin.json` when you do.
