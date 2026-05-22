# AWS CDK Pre-Commit Template

Pre-commit hooks for AWS CDK (Python) projects with CloudFormation security scanning and Python linting.

## Hooks Included

- **Generic checks** — trailing whitespace, line endings, YAML/JSON validation, secret detection
- **Checkov IaC scanning** — CIS AWS Foundations Benchmark checks against synthesized CloudFormation
- **Ruff linting** — fast Python linting with auto-fix
- **Ruff formatting** — consistent Python code formatting
- **CDK synth** — validates CDK app synthesizes successfully (pre-push only)

## Prerequisites

- Node.js with AWS CDK CLI (`npm install -g aws-cdk`)
- Python 3.10+ with virtual environment
- `pre-commit` and `checkov` packages

## Files to Copy

```
.pre-commit-config.yaml → repo root
.checkov.yaml           → repo root (update directory paths!)
```

## Post-Copy Checklist

1. Update `directory:` in `.checkov.yaml` to match your project structure
2. Verify Ruff version matches your project's `pyproject.toml` if applicable
3. Run `pre-commit install` in the target repo
4. Test with `pre-commit run --all-files`
