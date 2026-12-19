---
name: review-ops-scripts
description:
  "Review operational scripts that change a machine or its files, in any
  language, for failure behavior, artifact trust, rerun safety, and blast
  radius. Use when a change touches installers, bootstrap or setup scripts,
  update or cleanup scripts, dotfiles linking, or other glue that downloads,
  installs, links, or deletes."
---

## Review method

Establish the requested scope, target platforms, and who runs the script (a
user, root, CI, a first-boot hook). For a change review, focus on defects
introduced or exposed by the change. For an audit, assess the requested surface,
including existing defects.

Run the language's linter and formatter first (for shell, shellcheck and shfmt;
for Python, ruff or the repository's equivalent). Do not repeat what they
report. Then read the script in execution order. Read affected code and
configuration; consult history when intent matters. If tools are unavailable,
use the diff and targeted reads.

Follow each suspected issue to a concrete trigger and consequence. Check for
existing safeguards and counterexamples before reporting it. Prove behavior in
an isolated sandbox: a temporary `HOME`, a temp directory, a container, or a
dry-run flag. Do not run the script against the real machine, with `sudo`, or
against production resources for review. Do not modify the script unless asked.

## Focus

- Trace failure propagation using the language's actual semantics. In shell,
  check `set -e` limits (conditions, `&&`/`||` lists, subshells, pipelines
  without `pipefail`) and dead `$?` checks. In Python, check swallowed
  exceptions, ignored return codes, and `check=False`. Confirm the exit code is
  non-zero on every failure path.
- Check order of operations. Verify new artifacts before removing the old ones.
  A failure in the middle must not leave the machine with neither version.
- Trace every downloaded or fetched artifact: source, version pinning, and what
  verifies it (signature, build attestation, checksum from an independent
  channel). Say which guarantee the check gives and which it does not. A digest
  fetched from the same place as the file detects corruption, not compromise.
  Flag piping network data into an interpreter, and `latest` where
  reproducibility matters.
- Check privilege. Prefer per-user installs. Flag `sudo` or root where a user
  path works, writes to system paths, and files left root-owned inside the
  user's home.
- Check rerun safety. Run the script twice, and after a failure at each step.
  Look for appended duplicates, existing symlinks or files, and prompts that
  hang in non-interactive use. Idempotency is required for setup scripts; a
  one-shot migration may be exempt if it says so.
- Check blast radius. Trace destructive commands (`rm -rf`, overwrite, `mv`,
  `ln -sf`) to the paths they receive. Look for empty or unset variables, glob
  expansion, symlink targets, and paths outside the intended directory. Check
  temp files: unique creation, cleanup on every exit path, and no predictable
  names in shared directories.
- Check environment assumptions: required commands verified before use,
  architecture and OS handling, user-modified PATH or locale, spaces in paths,
  and shadowing (for example `/usr/local/bin` ahead of `~/.local/bin`).
- Check secrets and logs. Tokens must not appear in argv, logs, or
  world-readable files. Check file modes on anything written.
- Judge scope against the problem. A short script with one clear job and named
  constants is correct. Do not demand options, abstractions, or a rewrite in
  another language without showing a failure the current form causes.

## Findings

Lead with the verdict and its scope: ship, revise, or rework. If no actionable
issues were found, say so; this is not a guarantee of correctness.

Report findings once, ordered by severity. Each needs a precise file/line, the
failure condition, its impact, and the smallest useful fix. Separate verified
defects (with the sandbox command that showed them) from unresolved questions.
State missing evidence and checks that could not run. Do not invent certainty or
fill a finding quota.

Prefer data loss, security, and unrecoverable states over style. Mention
automated check failures when relevant; do not repeat their full output.
