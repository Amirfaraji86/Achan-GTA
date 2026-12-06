[CmdletBinding()]
param(
    [string]$Owner = 'Amirfaraji86',
    [string]$Repository = 'Achan-GTA',
    [ValidateSet('private', 'public')]
    [string]$Visibility = 'private'
)

$ErrorActionPreference = 'Stop'

function Require-Command([string]$Name) {
    if (-not (Get-Command $Name -ErrorAction SilentlyContinue)) {
        throw "Required command '$Name' was not found. Install Git, Rust, and GitHub CLI, then reopen PowerShell."
    }
}

Require-Command 'git'
Require-Command 'gh'
Require-Command 'cargo'

$projectRoot = (Get-Location).Path
if (-not (Test-Path (Join-Path $projectRoot 'Cargo.toml')) -or
    -not (Test-Path (Join-Path $projectRoot 'UPSTREAM_NOTICE.md'))) {
    throw 'Run this script from the root of the Achan-GTA project folder.'
}

# Do not accidentally stage or publish a parent repository when this folder is nested in one.
$gitRoot = (& git rev-parse --show-toplevel 2>$null)
if ($LASTEXITCODE -eq 0) {
    $gitRoot = (Resolve-Path $gitRoot).Path
    if ($gitRoot -ne (Resolve-Path $projectRoot).Path) {
        throw "This project is inside another Git repository ($gitRoot). Move Achan-GTA to its own folder before publishing."
    }
}

& gh auth status
if ($LASTEXITCODE -ne 0) { throw 'GitHub CLI is not authenticated. Run: gh auth login' }

$login = (& gh api user --jq .login).Trim()
if ($LASTEXITCODE -ne 0) { throw 'Could not identify the authenticated GitHub account.' }
if ($login -ine $Owner) {
    throw "Authenticated account is '$login', but this script is configured for '$Owner'. Sign in to the intended account or pass -Owner explicitly."
}

$fullName = "$Owner/$Repository"
& gh repo view $fullName *> $null
if ($LASTEXITCODE -eq 0) {
    throw "Repository $fullName already exists. This script will not overwrite or force-push to an existing repository."
}

Write-Host 'Checking the repository asset policy...' -ForegroundColor Cyan
& cargo xtask policy
if ($LASTEXITCODE -ne 0) { throw 'The asset-policy check failed. Nothing has been committed or published.' }

if (-not $gitRoot -or $LASTEXITCODE -ne 0) {
    & git init --initial-branch=main
    if ($LASTEXITCODE -ne 0) { throw 'git init failed.' }
}

$name = (& git config user.name 2>$null)
$email = (& git config user.email 2>$null)
if ([string]::IsNullOrWhiteSpace($name) -or [string]::IsNullOrWhiteSpace($email)) {
    throw "Configure your Git author first: git config --global user.name 'Your Name' ; git config --global user.email 'you@example.com'"
}

& git add -A
if ($LASTEXITCODE -ne 0) { throw 'git add failed.' }
& git diff --cached --quiet
if ($LASTEXITCODE -eq 0) {
    throw 'There are no staged changes to publish.'
}
& git commit -m 'Initial Achan GTA source baseline'
if ($LASTEXITCODE -ne 0) { throw 'Initial commit failed.' }

$visibilityFlag = "--$Visibility"
& gh repo create $fullName $visibilityFlag --source . --remote origin --push
if ($LASTEXITCODE -ne 0) {
    throw 'GitHub repository creation or push failed. The local commit is preserved; inspect GitHub CLI output before retrying.'
}

Write-Host "Published ($Visibility): https://github.com/$fullName" -ForegroundColor Green
