---
name: git-hooks
description: Installs configurable git hooks for pre-commit, pre-push, and commit-msg with built-in checks for linting, testing, and commit format.
version: 0.1.0
license: Apache-2.0
---

# Git Hooks

## Purpose

Install, list, and remove git hooks with pre-built checks. Supports pre-commit (lint, format, test), pre-push (test), and commit-msg (conventional commits, branch naming) hooks. Auto-detects project language (Node.js, Python, Go) for check commands.

## Quick Start

```bash
$ ./scripts/run.sh --hook pre-commit --check lint --check format
Installed pre-commit hook with checks: lint format
```

## Usage Examples

### Pre-commit with Linting and Tests

```bash
$ ./scripts/run.sh --hook pre-commit --check lint --check test
```

### Commit Message Format Enforcement

```bash
$ ./scripts/run.sh --hook commit-msg --check commit-format
```

### Branch Name Convention

```bash
$ ./scripts/run.sh --hook pre-push --check branch-name --check test
```

### Custom Check Command

```bash
$ ./scripts/run.sh --hook pre-commit --check "custom:cargo clippy"
```

### List Installed Hooks

```bash
$ ./scripts/run.sh --list
```

### Remove a Hook

```bash
$ ./scripts/run.sh --remove pre-commit
```

## Options Reference

| Flag           | Description                                    |
|----------------|------------------------------------------------|
| `--hook HOOK`  | Hook type: pre-commit, pre-push, commit-msg    |
| `--check CHECK`| Check to add (repeatable): lint, test, format, branch-name, commit-format, custom:<cmd> |
| `--repo DIR`   | Git repo path (default: .)                     |
| `--list`       | List installed hooks                           |
| `--remove HOOK`| Remove a hook                                  |
| `--force`      | Overwrite existing hooks                       |
| `--help`       | Show usage                                     |

## Error Handling

| Exit Code | Meaning                |
|-----------|------------------------|
| 0         | Success                |
| 1         | Usage/input error      |

## Validation

Run `scripts/test.sh` — 6 assertions.
