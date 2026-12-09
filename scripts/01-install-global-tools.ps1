<#
.SYNOPSIS
  KIEM TRA bo cong cu 100% Free (1 lan tren Windows) cho Solo Game Studio.
  Script KHONG tu cai Godot/Blender/Pixelorama; chi in trang thai va link tai.
  Ngoai le: co the tu tai RTK neu truyen -InstallRTK.
  Tuong thich Windows PowerShell 5.1+ (khong phu thuoc winget bat buoc).

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\scripts\01-install-global-tools.ps1
  powershell -ExecutionPolicy Bypass -File .\scripts\01-install-global-tools.ps1 -InstallRTK
#>

param(
    [switch]$InstallRTK
)

$ErrorActionPreference = "Continue"

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host " SOLO GAME STUDIO (100% FREE) - GLOBAL TOOLS CHECK" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "[NOTE] Script nay chi kiem tra va in huong dan cai dat." -ForegroundColor Gray
Write-Host "       Godot/Blender/Pixelorama/LDtk phai tai thu cong theo link ben duoi." -ForegroundColor Gray
Write-Host ""

function Test-Tool($cmd, $label) {
    $found = Get-Command $cmd -ErrorAction SilentlyContinue
    if ($found) {
        Write-Host "[OK]   $label -> $($found.Source)" -ForegroundColor Green
        return $true
    } else {
        Write-Host "[MISS] $label" -ForegroundColor Yellow
        return $false
    }
}

$hasGit     = Test-Tool "git" "Git (Version Control)"
$hasNode    = Test-Tool "node" "Node.js (Skills CLI / Phaser / Tools)"
$hasPython  = Test-Tool "python" "Python (Blender scripts / Raster QA)"
$hasGodot   = Test-Tool "godot" "Godot 4 CLI (them vao PATH hoac kiem tra thu muc cai dat)"
$hasBlender = Test-Tool "blender" "Blender CLI (3D modeling / bpy automation)"
$hasRTK     = Test-Tool "rtk" "RTK - Rust Token Killer (Nen output terminal giam 60-90% token)"
$hasWinget  = [bool](Get-Command "winget" -ErrorAction SilentlyContinue)
$hasScoop   = [bool](Get-Command "scoop" -ErrorAction SilentlyContinue)

Write-Host ""
Write-Host "Trinh quan ly goi tren may: winget=$hasWinget | scoop=$hasScoop" -ForegroundColor Gray
Write-Host ""

if ($InstallRTK -and (-not $hasRTK)) {
    Write-Host "Dang cai dat RTK (Rust Token Killer) tu GitHub Releases..." -ForegroundColor Cyan
    $binDir = Join-Path $env:USERPROFILE ".local\bin"
    New-Item -ItemType Directory -Force -Path $binDir | Out-Null
    $zipPath = Join-Path $env:TEMP "rtk-windows.zip"
    try {
        $release = Invoke-RestMethod -Uri "https://api.github.com/repos/rtk-ai/rtk/releases/latest" -UseBasicParsing
        $asset = $release.assets | Where-Object { $_.name -like "*x86_64-pc-windows-msvc.zip" } | Select-Object -First 1
        if ($asset) {
            Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $zipPath -UseBasicParsing
            Expand-Archive -Path $zipPath -DestinationPath $binDir -Force
            Remove-Item $zipPath -Force -ErrorAction SilentlyContinue
            $userPath = [Environment]::GetEnvironmentVariable("Path", "User")
            if ($userPath -notlike "*$binDir*") {
                [Environment]::SetEnvironmentVariable("Path", "$userPath;$binDir", "User")
                $env:Path += ";$binDir"
            }
            Write-Host "[OK] Da tai RTK vao $binDir. Hay mo terminal moi va chay: rtk init -g --agent antigravity" -ForegroundColor Green
        } else {
            Write-Host "[WARN] Khong tim thay file windows release trong RTK latest." -ForegroundColor Red
        }
    } catch {
        Write-Host "[ERR] Loi khi tai RTK: $($_.Exception.Message)" -ForegroundColor Red
    }
}

Write-Host "=== DANH SACH PHAN MEM 100% FREE NEN CAI TREN MAY ===" -ForegroundColor Cyan
Write-Host "1. Godot Engine 4.x (Standard - GDScript, KHONG can ban .NET neu xuat Web): https://godotengine.org/download/windows/"
Write-Host "2. Blender (3D, UV, Bake, Rigify): https://www.blender.org/download/"
Write-Host "3. Pixelorama (Pixel Art, Open-source): https://orama-interactive.itch.io/pixelorama"
Write-Host "4. LDtk (2D Level Editor): https://ldtk.io/"
Write-Host "5. Blockbench (Low-poly 3D de dung): https://www.blockbench.net/downloads"
Write-Host "6. Audacity (Edit SFX/Audio): https://www.audacityteam.org/download/"
Write-Host "7. Web Tools 0d (khong can cai): Bfxr / ChipTone (SFX), BeepBox (Nhac), Poly Pizza / Kenney.nl / Poly Haven (CC0 Assets)"
Write-Host "8. AccuRIG (Auto-rig nhan vat 3D free): https://actorcore.reallusion.com/auto-rig"
Write-Host ""
Write-Host "Meo cho Godot & Blender MCP:" -ForegroundColor Yellow
Write-Host "- Hay them thu muc chua godot.exe va blender.exe vao Windows PATH (hoac khai bao duong dan trong Godot Editor Settings)."
Write-Host "- Cai RTK tu dong bang cach chay lai script nay voi tham so: -InstallRTK"
