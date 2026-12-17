# 🧰 skills

Nikita's agent skills: 28 small, sharp tools for Claude Code, Codex, and
OpenCode.

Each skill does one job, says when to reach for it, and stops when the job is
done. No ceremony, no role-play, no "You are a world-class senior engineer".

```text
   you: "review this migration"
 agent: *reaches for review-sql*
   you: 😌
```

## Install

You need Node.js 22.20 or later. The [`skills`](https://github.com/vercel-labs/skills)
CLI copies every skill into `~/.agents/skills`. Codex and OpenCode read that
folder directly. Claude Code gets a symlink for each skill in `~/.claude/skills`.

```bash
npx skills add nikitabarskov/skills --global -a claude-code -a codex -a opencode --skill '*' --yes
```

Get new versions later:

```bash
npx skills update --global --yes
```

[dotfiles](https://github.com/nikitabarskov/dotfiles) runs the install command
from `install.sh`.

## The toolbox

**Model-invoked** skills fire on their own when a request matches their
description. You can also type them, for example `/git-commit`.
**User-invoked** skills fire only when you type their name. They cost no
context until then.

### 🛠️ Build and ship

| Skill                                                         | What it does                                                    |
| ------------------------------------------------------------- | --------------------------------------------------------------- |
| [plan](./skills/plan/SKILL.md)                                | Turns a task into a plan with design decisions and work orders. |
| [implement](./skills/implement/SKILL.md)                      | Executes a plan work order by work order and proves each one.   |
| [roadmap](./skills/roadmap/SKILL.md)                          | Breaks a big goal into prioritized deliverables, then Linear.   |
| [git-commit](./skills/git-commit/SKILL.md)                    | Writes an atomic commit message from the staged diff.           |
| [pr](./skills/pr/SKILL.md)                                    | Writes the PR title and body from what the branch really does.  |
| [address-pr-comments](./skills/address-pr-comments/SKILL.md) | Triages review comments, fixes, drafts replies, resolves.       |

### 🔍 Review

Each reviewer looks for defects with a trigger and a consequence, not style
nits.

| Skill                                                         | Looks at                                                   |
| ------------------------------------------------------------- | ---------------------------------------------------------- |
| [review-api](./skills/review-api/SKILL.md)                    | REST and gRPC contracts, compatibility, retry safety.      |
| [review-architecture](./skills/review-architecture/SKILL.md)  | Designs against requirements, failure modes, running cost. |
| [review-backend](./skills/review-backend/SKILL.md)            | Service logic, persistence, queues, distributed calls.     |
| [review-cicd](./skills/review-cicd/SKILL.md)                  | Pipelines, trust boundaries, artifacts, deploy safety.     |
| [review-dataml](./skills/review-dataml/SKILL.md)              | Data and ML pipelines, leakage, train/serve skew.          |
| [review-frontend](./skills/review-frontend/SKILL.md)          | UI bugs, security, accessibility, loading.                 |
| [review-golang](./skills/review-golang/SKILL.md)              | Go correctness, concurrency, resource lifetime.            |
| [review-infra](./skills/review-infra/SKILL.md)                | Terraform, Pulumi, Kubernetes, containers.                 |
| [review-python](./skills/review-python/SKILL.md)              | Python runtime correctness, async, resources.              |
| [review-react](./skills/review-react/SKILL.md)                | React state, effects, rendering.                           |
| [review-security](./skills/review-security/SKILL.md)          | Exploitable trust-boundary failures.                       |
| [review-sql](./skills/review-sql/SKILL.md)                    | Queries, schemas, migrations, locking.                     |
| [review-tanstack](./skills/review-tanstack/SKILL.md)          | TanStack Router and Query, cache, mutations.               |
| [review-typescript](./skills/review-typescript/SKILL.md)      | Unsound types that fail at runtime.                        |

### ✍️ Write

| Skill                                                           | What it does                                           |
| --------------------------------------------------------------- | ------------------------------------------------------ |
| [design-doc](./skills/design-doc/SKILL.md)                      | Makes an engineering decision reviewable on paper.     |
| [write-docs](./skills/write-docs/SKILL.md)                      | Writes docs from the code, not from hope.              |
| [update-readme](./skills/update-readme/SKILL.md)                | Refreshes a README with commands that actually work.   |
| [edit-article](./skills/edit-article/SKILL.md)                  | Edits an article for true claims and working examples. |
| [create-skill](./skills/create-skill/SKILL.md)                  | Writes a new skill for this repo.                      |
| [create-system-prompt](./skills/create-system-prompt/SKILL.md)  | Writes a system prompt for an LLM task.                |

### 🧹 Housekeeping (user-invoked)

| Skill                                                                                     | What it does                                       |
| ----------------------------------------------------------------------------------------- | -------------------------------------------------- |
| [init-agent-docs](./skills/init-agent-docs/SKILL.md)                                      | Folds agent instructions into README.md.           |
| [review-skills-after-model-upgrade](./skills/review-skills-after-model-upgrade/SKILL.md)  | Re-tests the skills when a new model arrives.      |

## Develop

Tools come from `mise.toml`. Recipes are in the `justfile`.

```bash
just fmt       # format every file with oxfmt
just check     # check formatting, parse every SKILL.md, list the skills
just dev       # install from this checkout, to try an edit before you push
just install   # install from GitHub again
just update    # pull the latest pushed skills
```

`just dev` points the global lock file at this checkout. Run `just install`
after you push, so `just update` reads from GitHub again.

## Agent instructions

- Put one skill in one folder: `skills/<name>/SKILL.md`. The folder name and
  the `name` field are equal: lowercase letters, digits, and hyphens.
- Give each skill one invocation:
  - Model-invoked (default): the description says what the skill does, then
    "Use when" with one trigger for each distinct case.
  - User-invoked: set `disable-model-invocation: true`, write a one-line
    description for a human, and add `agents/openai.yaml` with
    `policy.allow_implicit_invocation: false` so Codex agrees.
- Keep each meaning in one place. Write what the agent must do, not what it
  must avoid, unless it is a hard limit.
- Add or rename a skill, then update the tables above.
- Run `just check` before you commit.

## Credits

The invocation split and the writing rules come from
[mattpocock/skills](https://github.com/mattpocock/skills). Go read his
`writing-for-agents` skill. 🙌
