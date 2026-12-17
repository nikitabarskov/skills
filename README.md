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

You need Node.js 22.20 or later. The
[`skills`](https://github.com/vercel-labs/skills) CLI copies every skill into
`~/.agents/skills`. Codex and OpenCode read that folder directly. Claude Code
gets a symlink for each skill in `~/.claude/skills`.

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

Skills live in one folder per bucket: `skills/<bucket>/<name>/SKILL.md`.

| Bucket                                           | Skills | What is in it                                        |
| ------------------------------------------------ | -----: | ---------------------------------------------------- |
| [🛠️ engineering](./skills/engineering/README.md) |      6 | Plan, implement, commit, open PRs, answer reviews.   |
| [🔍 review](./skills/review/README.md)           |     14 | One reviewer per area: Go, SQL, infra, security, ... |
| [✍️ writing](./skills/writing/README.md)         |      6 | Design docs, READMEs, articles, prompts, new skills. |
| [🧹 maintenance](./skills/maintenance/README.md) |      2 | Upkeep of agent docs and of the skills themselves.   |

**Model-invoked** skills fire on their own when a request matches their
description. You can also type them, for example `/git-commit`. **User-invoked**
skills fire only when you type their name. They cost no context until then. All
user-invoked skills live in `maintenance/`.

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

- Put one skill in one folder: `skills/<bucket>/<name>/SKILL.md`. The folder
  name and the `name` field are equal: lowercase letters, digits, and hyphens.
  Skill names are unique across buckets.
- Put user-invoked skills in `maintenance/`, and model-invoked skills in the
  bucket that matches their job.
- Give each skill one invocation:
  - Model-invoked (default): the description says what the skill does, then "Use
    when" with one trigger for each distinct case.
  - User-invoked: set `disable-model-invocation: true`, write a one-line
    description for a human, and add `agents/openai.yaml` with
    `policy.allow_implicit_invocation: false` so Codex agrees.
- Keep each meaning in one place. Write what the agent must do, not what it must
  avoid, unless it is a hard limit.
- Add, move, or rename a skill, then update its bucket `README.md` and the skill
  count above.
- Run `just check` before you commit.

## Credits

The invocation split and the writing rules come from
[mattpocock/skills](https://github.com/mattpocock/skills). Go read his
`writing-for-agents` skill. 🙌
