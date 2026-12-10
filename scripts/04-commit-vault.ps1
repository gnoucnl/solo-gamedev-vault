<#
.SYNOPSIS
  Commit (va push neu co remote) thay doi cua vault de backup.

.PARAMETER Message
  Commit message.

.PARAMETER SkipVerify
  Bo qua buoc kiem tra vault (05-verify-vault.ps1). Chi dung khi dang sua do.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\scripts\04-commit-vault.ps1 -Message "feat: add audio skill"
#>

param(
    [string]$Message = "chore: update vault",
    [switch]$SkipVerify
)

$ErrorActionPreference = "Stop"
$VaultRoot = Split-Path -Parent $PSScriptRoot

Push-Location $VaultRoot
try {
    if (-not (Test-Path ".git")) {
        Write-Host "[ERR] Chua co .git. Chay: git init" -ForegroundColor Red
        exit 1
    }

    if (-not (Get-Command "git" -ErrorAction SilentlyContinue)) {
        Write-Host "[ERR] Khong tim thay git." -ForegroundColor Red
        exit 1
    }

    # Chan commit khi vault lech version / gay link / thieu file nguon.
    if (-not $SkipVerify) {
        $verify = Join-Path $PSScriptRoot "05-verify-vault.ps1"
        if (Test-Path $verify) {
            & $verify -Quiet
            if ($LASTEXITCODE -ne 0) {
                Write-Host "[ERR] 05-verify-vault.ps1 bao loi. Sua truoc khi commit (hoac dung -SkipVerify)." -ForegroundColor Red
                exit 1
            }
        }
    }

    git add -A
    git diff --cached --quiet
    if ($LASTEXITCODE -eq 0) {
        Write-Host "[INFO] Khong co thay doi de commit." -ForegroundColor Yellow
    } else {
        git commit -m $Message
        if ($LASTEXITCODE -ne 0) {
            Write-Host "[ERR] Commit that bai. Kiem tra git user.name / user.email." -ForegroundColor Red
            exit 1
        }
        Write-Host "[OK] Da commit: $Message" -ForegroundColor Green
    }

    $remote = git remote
    if ($remote) {
        git push
        if ($LASTEXITCODE -ne 0) {
            Write-Host "[WARN] Push that bai. Kiem tra remote/upstream." -ForegroundColor Yellow
            exit 1
        }
        Write-Host "[OK] Da push len remote." -ForegroundColor Green
    } else {
        Write-Host "[INFO] Chua co remote. Them bang:" -ForegroundColor Yellow
        Write-Host "       git remote add origin <URL>" -ForegroundColor Gray
        Write-Host "       git push -u origin main" -ForegroundColor Gray
    }
} finally {
    Pop-Location
}

# Luon ket thuc bang 0 khi moi buoc da OK; neu khong, PowerShell co the thua ke
# $LASTEXITCODE = 1 cua `git diff --cached --quiet` (vi du khi co thay doi).
exit 0
