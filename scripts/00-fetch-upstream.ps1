<#
.SYNOPSIS
  Clone cac repo nguon mo can thiet vao upstream/ (neu chua co).

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\scripts\00-fetch-upstream.ps1
  powershell -ExecutionPolicy Bypass -File .\scripts\00-fetch-upstream.ps1 -Force
#>

param(
    [switch]$Force
)

$ErrorActionPreference = "Stop"
$VaultRoot = Split-Path -Parent $PSScriptRoot
$UpstreamDir = Join-Path $VaultRoot "upstream"

New-Item -ItemType Directory -Force -Path $UpstreamDir | Out-Null

$repos = @(
    @{
        Name = "awesome-gamedev-agent-skills"
        Url  = "https://github.com/gamedev-skills/awesome-gamedev-agent-skills.git"
    },
    @{
        Name = "caveman"
        Url  = "https://github.com/JuliusBrussee/caveman.git"
    }
)

Write-Host "=== FETCH UPSTREAM: $UpstreamDir ===" -ForegroundColor Cyan

if (-not (Get-Command "git" -ErrorAction SilentlyContinue)) {
    Write-Host "[ERR] Khong tim thay git. Cai Git for Windows truoc." -ForegroundColor Red
    exit 1
}

foreach ($repo in $repos) {
    $dst = Join-Path $UpstreamDir $repo.Name

    if (Test-Path (Join-Path $dst ".git")) {
        Write-Host "[SKIP] $($repo.Name) da co." -ForegroundColor Green
        continue
    }

    if (Test-Path $dst) {
        if (-not $Force) {
            Write-Warning "$dst da ton tai nhung khong phai git repo. Dung -Force de xoa va clone lai."
            continue
        }
        Remove-Item $dst -Recurse -Force
    }

    Write-Host "-> Cloning $($repo.Name)..." -ForegroundColor Yellow
    git clone --depth 1 $repo.Url $dst
    if ($LASTEXITCODE -ne 0) {
        Write-Host "[ERR] Clone that bai: $($repo.Name)" -ForegroundColor Red
        exit 1
    }
}

Write-Host ""
Write-Host "[DONE] Upstream san sang." -ForegroundColor Green
Write-Host "Cap nhat ve sau: scripts/03-update-vault.ps1" -ForegroundColor Cyan
