<#
.SYNOPSIS
  Cap nhat cac repo skill nguon mo trong upstream/ bang git pull.
  Khong lam anh huong den cac du an game da tao truoc do.
#>

$ErrorActionPreference = "Continue"
$VaultRoot = Split-Path -Parent $PSScriptRoot
$UpstreamDir = Join-Path $VaultRoot "upstream"

Write-Host "=== CAP NHAT KHO TONG: $UpstreamDir ===" -ForegroundColor Cyan

if (-not (Test-Path $UpstreamDir)) {
    Write-Host "[ERR] Chua co upstream/. Chay scripts/00-fetch-upstream.ps1 truoc." -ForegroundColor Red
    exit 1
}

Get-ChildItem $UpstreamDir -Directory | ForEach-Object {
    $repoDir = $_.FullName
    if (Test-Path (Join-Path $repoDir ".git")) {
        Write-Host ""
        Write-Host "-> Updating $($_.Name)..." -ForegroundColor Yellow
        Push-Location $repoDir
        $before = git rev-parse --short HEAD 2>$null
        git pull --ff-only
        $after = git rev-parse --short HEAD 2>$null
        Pop-Location
        Write-Host "   Commit: $before -> $after" -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "[DONE] Hoan tat cap nhat Kho Tong." -ForegroundColor Cyan
Write-Host "[INFO] Project da tao KHONG tu dong duoc cap nhat. Neu muon ap dung ban moi:" -ForegroundColor Yellow
Write-Host "       - Copy lai references/ can thiet, hoac" -ForegroundColor Gray
Write-Host "       - Tao project moi bang scripts/02-provision-project.ps1 roi doi chieu." -ForegroundColor Gray
