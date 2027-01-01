# Ledgerly v1.8.1 - push this release to GitHub
# ---------------------------------------------------------------
# 1. Extract Ledgerly-GitHub-Source.zip OVER your existing
#    github clone folder (replace files - do NOT delete the
#    .git folder).
# 2. Copy this script into that same clone folder.
# 3. Open PowerShell in that folder and run this FULL line
#    (the word "powershell" at the start is required - pasting
#     only "-ExecutionPolicy Bypass -File ..." fails with
#     "'-ExecutionPolicy' is not recognized"):
#      powershell -ExecutionPolicy Bypass -File .\update-github-v1.8.1.ps1
#    Or simply double-click update-github-v1.8.1.bat (same folder).
# It commits everything, pushes the branch, then tags v1.8.1 and
# pushes the tag, which triggers the Windows release build in
# GitHub Actions (Rudy819/ledgerly).
# ---------------------------------------------------------------

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

Write-Host "Checking git..." -ForegroundColor Cyan
git --version | Out-Null
$inside = git rev-parse --is-inside-work-tree 2>$null
if ($inside -ne "true") {
    Write-Host "This folder is not a git clone. Extract the source ZIP over your existing clone folder first (keep the .git folder), then run this script from inside it." -ForegroundColor Red
    Read-Host "Press Enter to close"
    exit 1
}

$branch = git branch --show-current
if (-not $branch) { $branch = "main" }
Write-Host "Branch: $branch" -ForegroundColor Cyan

$status = git status --porcelain
if ($status) {
    Write-Host "Changes found - committing..." -ForegroundColor Cyan
    git add -A
    git commit -m "Release 1.8.1: issuer-verified rewards, sidebar version, What's New splash screen"
} else {
    Write-Host "No uncommitted changes - code was already committed." -ForegroundColor Yellow
}

Write-Host "Pushing $branch to GitHub..." -ForegroundColor Cyan
git push origin $branch

$existingTag = git tag -l "v1.8.1"
if ($existingTag) {
    Write-Host "Tag v1.8.1 already exists locally - pushing tags anyway." -ForegroundColor Yellow
} else {
    git tag v1.8.1
    Write-Host "Tag v1.8.1 created." -ForegroundColor Cyan
}

Write-Host "Pushing tag v1.8.1 (triggers the release build)..." -ForegroundColor Cyan
git push origin v1.8.1

Write-Host ""
Write-Host "Done. Watch the build here:" -ForegroundColor Green
Write-Host "  https://github.com/Rudy819/ledgerly/actions"
Write-Host "When it finishes, the release with Ledgerly Setup 1.8.1.exe will appear under:"
Write-Host "  https://github.com/Rudy819/ledgerly/releases/tag/v1.8.1"
Read-Host "Press Enter to close"
