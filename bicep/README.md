# Bicep Pre-Commit Template

Pre-commit hooks for Azure IaC projects using Bicep, ARM templates, and PowerShell scripts.

## Hooks Included

- **Generic checks** — trailing whitespace, line endings, YAML/JSON validation, secret detection
- **Checkov IaC scanning** — CIS Azure Foundations Benchmark checks against Bicep and ARM files
- **Bicep linting** — `az bicep lint` and `az bicep build` validation via local hook
- **PowerShell analysis** — PSScriptAnalyzer for `.ps1` files via local hook

## Prerequisites

- Azure CLI with Bicep installed (`az bicep install`)
- PSScriptAnalyzer module (auto-installed by the hook if missing)
- Python with `pre-commit` and `checkov` packages

## Files to Copy

```
.pre-commit-config.yaml   → repo root
.checkov.yaml              → repo root (update directory paths!)
scripts/validate-bicep.ps1 → scripts/
scripts/validate-powershell.ps1 → scripts/
```

## Post-Copy Checklist

1. Update `directory:` in `.checkov.yaml` to match your repo's Bicep/template folder names
2. Run `pre-commit install` in the target repo
3. Test with `pre-commit run --all-files`
