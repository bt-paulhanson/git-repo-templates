# Generic Pre-Commit Template

Universal file quality and security checks suitable for any repository.

## Hooks Included

- **Trailing whitespace** — removes trailing whitespace from all files
- **End-of-file fixer** — ensures files end with a newline
- **YAML/JSON validation** — catches syntax errors before commit
- **Merge conflict markers** — prevents committing unresolved conflicts
- **Line ending enforcement** — normalizes to LF
- **Large file prevention** — blocks files over 500KB
- **Private key detection** — prevents accidentally committing secrets

## Setup

```bash
cp .pre-commit-config.yaml /path/to/your/repo/
cd /path/to/your/repo
pip install pre-commit
pre-commit install
```
