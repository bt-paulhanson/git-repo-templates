#!/usr/bin/env pwsh
<#
.SYNOPSIS
    Pre-commit hook for Bicep file validation

.DESCRIPTION
    Validates Bicep files using Azure CLI bicep linter and build commands.
    Used by pre-commit to ensure Bicep files are syntactically correct and
    follow best practices before committing.

.PARAMETER Files
    Array of Bicep file paths to validate (passed by pre-commit)

.EXAMPLE
    .\validate-bicep.ps1 bicep/main.bicep bicep/modules/dns.bicep
#>

[CmdletBinding()]
param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$Files
)

$ErrorActionPreference = 'Continue'
$exitCode = 0

Write-Host "🔍 Validating Bicep files..." -ForegroundColor Cyan

try {
    $null = Get-Command az -ErrorAction Stop
} catch {
    Write-Host "❌ Azure CLI not found. Please install: https://aka.ms/azure-cli" -ForegroundColor Red
    exit 1
}

try {
    az bicep version | Out-Null
} catch {
    Write-Host "❌ Bicep not installed. Installing..." -ForegroundColor Yellow
    az bicep install
}

foreach ($file in $Files) {
    if (-not (Test-Path $file)) {
        Write-Host "⚠️  File not found: $file" -ForegroundColor Yellow
        continue
    }

    Write-Host "`n📄 Validating: $file" -ForegroundColor White

    Write-Host "  → Running bicep lint..." -ForegroundColor Gray
    $lintOutput = az bicep lint --file $file 2>&1
    $lintExitCode = $LASTEXITCODE

    if ($lintExitCode -ne 0) {
        Write-Host "  ❌ Linting failed" -ForegroundColor Red
        Write-Host $lintOutput -ForegroundColor Red
        $exitCode = 1
    } else {
        Write-Host "  ✅ Linting passed" -ForegroundColor Green
    }

    Write-Host "  → Running bicep build..." -ForegroundColor Gray
    az bicep build --file $file --stdout 2>&1 | Out-Null
    $buildExitCode = $LASTEXITCODE

    if ($buildExitCode -ne 0) {
        Write-Host "  ❌ Build failed" -ForegroundColor Red
        $exitCode = 1
    } else {
        Write-Host "  ✅ Build successful" -ForegroundColor Green
    }
}

if ($exitCode -eq 0) {
    Write-Host "`n✅ All Bicep files validated successfully" -ForegroundColor Green
} else {
    Write-Host "`n❌ Bicep validation failed. Please fix the errors above." -ForegroundColor Red
}

exit $exitCode
