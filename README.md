# Git Repo Templates

Pre-commit hook templates for bootstrapping new repositories with consistent code quality and security scanning.

## Templates

| Template | Use Case |
|----------|----------|
| `generic/` | Any project — file hygiene, YAML/JSON validation, secret detection |
| `bicep/` | Azure IaC projects using Bicep — includes Checkov security scanning, Bicep linting, and PowerShell analysis |
| `awscdk/` | AWS CDK (Python) projects — includes Checkov for CloudFormation, Python linting with Ruff |

## Usage

1. Copy the desired template files into your new repo root:

   ```powershell
   # Example: bootstrap a new Bicep project
   $templatePath = "C:\Users\hanpau001\git\misc\git-repo-templates\bicep"
   $targetRepo = "C:\Users\hanpau001\git\my-new-repo"

   Copy-Item "$templatePath\.pre-commit-config.yaml" $targetRepo
   Copy-Item "$templatePath\.checkov.yaml" $targetRepo
   Copy-Item "$templatePath\scripts" "$targetRepo\scripts" -Recurse
   ```

2. Install pre-commit in the target repo:

   ```bash
   pip install pre-commit
   pre-commit install
   ```

3. Review and customize the copied config — update directory paths in `.checkov.yaml` and adjust hook settings as needed.

## Updating Templates

When improving hooks, update the template here first, then propagate to individual repos as needed.
