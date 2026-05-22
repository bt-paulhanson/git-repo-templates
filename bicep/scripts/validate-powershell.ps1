#!/usr/bin/env pwsh
<#
.SYNOPSIS
    Pre-commit hook for PowerShell script validation

.DESCRIPTION
    Validates PowerShell scripts using PSScriptAnalyzer to enforce best practices
    and catch common errors before committing.

.PARAMETER Files
    Array of PowerShell file paths to validate (passed by pre-commit)

.EXAMPLE
    .\validate-powershell.ps1 scripts/deploy.ps1 scripts/add-dns-record.ps1
#>

[CmdletBinding()]
param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$Files
)

$ErrorActionPreference = 'Continue'
$exitCode = 0

Write-Host "🔍 Validating PowerShell scripts..." -ForegroundColor Cyan

if (-not (Get-Module -ListAvailable -Name PSScriptAnalyzer)) {
    Write-Host "❌ PSScriptAnalyzer not found. Installing..." -ForegroundColor Yellow
    try {
        Install-Module -Name PSScriptAnalyzer -Scope CurrentUser -Force -ErrorAction Stop
        Write-Host "✅ PSScriptAnalyzer installed successfully" -ForegroundColor Green
    } catch {
        Write-Host "❌ Failed to install PSScriptAnalyzer: $_" -ForegroundColor Red
        Write-Host "Please install manually: Install-Module -Name PSScriptAnalyzer -Scope CurrentUser" -ForegroundColor Yellow
        exit 1
    }
}

Import-Module PSScriptAnalyzer

foreach ($file in $Files) {
    if (-not (Test-Path $file)) {
        Write-Host "⚠️  File not found: $file" -ForegroundColor Yellow
        continue
    }

    Write-Host "`n📄 Analyzing: $file" -ForegroundColor White

    $results = Invoke-ScriptAnalyzer -Path $file -Severity Error, Warning

    if ($results.Count -eq 0) {
        Write-Host "  ✅ No issues found" -ForegroundColor Green
    } else {
        $errors = $results | Where-Object { $_.Severity -eq 'Error' }
        $warnings = $results | Where-Object { $_.Severity -eq 'Warning' }

        if ($errors.Count -gt 0) {
            Write-Host "  ❌ Found $($errors.Count) error(s)" -ForegroundColor Red
            $exitCode = 1
        }

        if ($warnings.Count -gt 0) {
            Write-Host "  ⚠️  Found $($warnings.Count) warning(s)" -ForegroundColor Yellow
        }

        foreach ($result in $results) {
            $icon = if ($result.Severity -eq 'Error') { '❌' } else { '⚠️ ' }
            $color = if ($result.Severity -eq 'Error') { 'Red' } else { 'Yellow' }

            Write-Host "  $icon Line $($result.Line): $($result.Message)" -ForegroundColor $color
            Write-Host "     Rule: $($result.RuleName)" -ForegroundColor Gray
        }
    }
}

if ($exitCode -eq 0) {
    Write-Host "`n✅ All PowerShell scripts validated successfully" -ForegroundColor Green
} else {
    Write-Host "`n❌ PowerShell validation failed. Please fix the errors above." -ForegroundColor Red
}

exit $exitCode
