repository := "nikitabarskov/skills"
agents := "-a claude-code -a codex -a opencode"

# Install every skill from GitHub into ~/.agents/skills
install:
    skills add {{ repository }} --global {{ agents }} --skill '*' --yes

# Install every skill from this checkout, to try edits before pushing
dev:
    skills add . --global {{ agents }} --skill '*' --yes

# Format every file in place
fmt:
    oxfmt --write .

# Check formatting, then parse every SKILL.md and list the skills
check:
    oxfmt --check .
    skills add . --list

# Pull the latest pushed skills into ~/.agents/skills
update:
    skills update --global --yes
