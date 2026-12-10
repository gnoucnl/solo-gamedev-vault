<#
.SYNOPSIS
  Tao hoac cai dat bo skill, rule, template va CI/CD tu Kho Tong vao 1 du an game cu the (TON 0 TOKEN AI!).

.PARAMETER ProjectPath
  Duong dan thu muc du an game dich.

.PARAMETER Engine
  Chon: godot4 | unity6 | phaser (mac dinh: godot4)

.PARAMETER Dimension
  Chon: 2d | 3d | both (mac dinh: both)

.PARAMETER Genre
  Tuy chon the loai trong upstream/genres: platformer | roguelike | rpg | fps-shooter | tower-defense | card-game | puzzle | survival-crafting | visual-novel

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\scripts\02-provision-project.ps1 -ProjectPath "C:\Users\GnouC\.gemini\antigravity\scratch\my-first-game" -Engine godot4 -Dimension 2d -Genre platformer
#>

param(
    [Parameter(Mandatory = $true)]
    [string]$ProjectPath,

    [ValidateSet("godot4", "unity6", "phaser")]
    [string]$Engine = "godot4",

    [ValidateSet("2d", "3d", "both")]
    [string]$Dimension = "both",

    [ValidateSet("", "platformer", "roguelike", "rpg", "fps-shooter", "tower-defense", "card-game", "puzzle", "survival-crafting", "visual-novel")]
    [string]$Genre = ""
)

$ErrorActionPreference = "Stop"

$VaultRoot = Split-Path -Parent $PSScriptRoot
$UpstreamSkills = Join-Path $VaultRoot "upstream\awesome-gamedev-agent-skills\skills"
$GodotSkeleton = Join-Path $VaultRoot "templates\godot"
$VaultVersion = "1.4.3"

Write-Host "=== PROVISIONING PROJECT: $ProjectPath ===" -ForegroundColor Cyan
Write-Host "Engine: $Engine | Dimension: $Dimension | Genre: $(if ($Genre) { $Genre } else { 'None' })" -ForegroundColor Gray

# 1. Tao thu muc goc va cau truc chuan Antigravity
$skillsOut = Join-Path $ProjectPath ".agents\skills"
$docsOut   = Join-Path $ProjectPath "docs"
$specsOut  = Join-Path $ProjectPath "specs"
$testsOut  = Join-Path $ProjectPath "tests"
$assetsOut = Join-Path $ProjectPath "assets"
New-Item -ItemType Directory -Force -Path $skillsOut, $docsOut, $specsOut, $testsOut | Out-Null

# Unity da co thu muc Assets/ rieng; khong tao assets/ lowercase de tranh nham.
if ($Engine -ne "unity6") {
    New-Item -ItemType Directory -Force -Path $assetsOut | Out-Null
    foreach ($assetDir in @("2d", "3d", "audio", "ui")) {
        New-Item -ItemType Directory -Force -Path (Join-Path $assetsOut $assetDir) | Out-Null
    }
}

function Copy-Dir($src, $dst) {
    if (Test-Path $src) {
        New-Item -ItemType Directory -Force -Path $dst | Out-Null
        Copy-Item -Path (Join-Path $src "*") -Destination $dst -Recurse -Force
    } else {
        Write-Warning "Khong tim thay nguon: $src"
    }
}

# 2. Copy common skills (Progressive Disclosure - chi giu 6-8 skill goc)
Copy-Dir (Join-Path $VaultRoot "catalog\common-skills\gamedev-architect")      (Join-Path $skillsOut "gamedev-architect")
Copy-Dir (Join-Path $VaultRoot "catalog\common-skills\visual-qa-playtest")     (Join-Path $skillsOut "visual-qa-playtest")
Copy-Dir (Join-Path $VaultRoot "catalog\common-skills\qa-git-cicd")           (Join-Path $skillsOut "qa-git-cicd")
Copy-Dir (Join-Path $VaultRoot "catalog\common-skills\production-disciplines") (Join-Path $skillsOut "production-disciplines")
Copy-Dir (Join-Path $VaultRoot "catalog\common-skills\caveman")               (Join-Path $skillsOut "caveman")
Copy-Dir (Join-Path $VaultRoot "catalog\common-skills\fix-discipline")        (Join-Path $skillsOut "fix-discipline")
Copy-Dir (Join-Path $VaultRoot "catalog\common-skills\session-handoff")       (Join-Path $skillsOut "session-handoff")

if ($Dimension -eq "2d" -or $Dimension -eq "both") {
    Copy-Dir (Join-Path $VaultRoot "catalog\common-skills\2d-sprite-tilemap-pipeline") (Join-Path $skillsOut "2d-sprite-tilemap-pipeline")
    $rasterScriptsSrc = Join-Path $UpstreamSkills "disciplines\create-game-assets\scripts"
    if (Test-Path $rasterScriptsSrc) {
        Copy-Dir $rasterScriptsSrc (Join-Path $skillsOut "2d-sprite-tilemap-pipeline\scripts")
    }
}

if ($Dimension -eq "3d" -or $Dimension -eq "both") {
    Copy-Dir (Join-Path $VaultRoot "catalog\common-skills\3d-asset-pipeline") (Join-Path $skillsOut "3d-asset-pipeline")
    $blenderOut = Join-Path $ProjectPath "tools\blender"
    New-Item -ItemType Directory -Force -Path $blenderOut | Out-Null
    Copy-Item -Path (Join-Path $VaultRoot "blender-scripts\*.py") -Destination $blenderOut -Force
}

# i18n tooling (dung chung moi engine): sinh pseudo-locale + bao cao chuoi dai
$i18nOut = Join-Path $ProjectPath "tools\i18n"
New-Item -ItemType Directory -Force -Path $i18nOut | Out-Null
Copy-Item (Join-Path $VaultRoot "scripts\pseudo-localize.py") (Join-Path $i18nOut "pseudo_localize.py") -Force

# Optional Genre reference inside gamedev-architect/references/
if ($Genre) {
    $genreSrc = Join-Path $UpstreamSkills "genres\$Genre\SKILL.md"
    if (Test-Path $genreSrc) {
        $genreRefDir = Join-Path $skillsOut "gamedev-architect\references"
        New-Item -ItemType Directory -Force -Path $genreRefDir | Out-Null
        Copy-Item $genreSrc (Join-Path $genreRefDir "genre-$Genre.md") -Force
    }
}

# 3. Copy Engine-specific pack & templates
switch ($Engine) {
    "godot4" {
        Copy-Item (Join-Path $VaultRoot "catalog\engine-packs\godot4\AGENTS.md") (Join-Path $ProjectPath "AGENTS.md") -Force
        $godotSkillDst = Join-Path $skillsOut "godot4-master"
        Copy-Dir (Join-Path $VaultRoot "catalog\engine-packs\godot4\godot4-master") $godotSkillDst

        # Godot skeleton: project.godot, scene, test runner, export presets.
        # Khong ghi de file da co de tranh mat chinh sua cua nguoi dung.
        $godotFiles = @(
            "project.godot",
            "export_presets.cfg",
            "scenes\main.tscn",
            "tests\test_runner.gd"
        )
        foreach ($rel in $godotFiles) {
            $dst = Join-Path $ProjectPath $rel
            $parent = Split-Path -Parent $dst
            if (-not (Test-Path $parent)) {
                New-Item -ItemType Directory -Force -Path $parent | Out-Null
            }
            if (-not (Test-Path $dst)) {
                Copy-Item (Join-Path $GodotSkeleton $rel) $dst -Force
            }
        }

        $refsOut = Join-Path $godotSkillDst "references"
        New-Item -ItemType Directory -Force -Path $refsOut | Out-Null
        $godotList = @(
            "godot-gdscript", "godot-nodes-scenes", "godot-signals-groups",
            "godot-resources", "godot-physics", "godot-ui-control",
            "godot-audio", "godot-shaders", "godot-animation",
            "godot-export", "godot-gdscript-headless-testing"
        )
        if ($Dimension -eq "2d" -or $Dimension -eq "both") {
            $godotList += @("godot-2d-movement", "godot-tilemap")
        }
        if ($Dimension -eq "3d" -or $Dimension -eq "both") {
            $godotList += @("godot-3d-essentials")
        }
        foreach ($g in $godotList) {
            $srcFile = Join-Path $UpstreamSkills "godot\$g\SKILL.md"
            if (Test-Path $srcFile) {
                Copy-Item $srcFile (Join-Path $refsOut "$g.md") -Force
            }
        }

        Copy-Item (Join-Path $VaultRoot "templates\gitignore\godot4.gitignore") (Join-Path $ProjectPath ".gitignore") -Force
        Copy-Item (Join-Path $VaultRoot "templates\gitattributes\godot4.gitattributes") (Join-Path $ProjectPath ".gitattributes") -Force
        $ghDir = Join-Path $ProjectPath ".github\workflows"
        New-Item -ItemType Directory -Force -Path $ghDir | Out-Null
        Copy-Item (Join-Path $VaultRoot "templates\cicd\godot-ci-itch.yml") (Join-Path $ghDir "godot-ci-itch.yml") -Force
    }
    "unity6" {
        Copy-Item (Join-Path $VaultRoot "catalog\engine-packs\unity6\AGENTS.md") (Join-Path $ProjectPath "AGENTS.md") -Force
        Copy-Item (Join-Path $VaultRoot "templates\gitignore\unity6.gitignore") (Join-Path $ProjectPath ".gitignore") -Force
        Copy-Item (Join-Path $VaultRoot "templates\gitattributes\unity6.gitattributes") (Join-Path $ProjectPath ".gitattributes") -Force
        $ghDir = Join-Path $ProjectPath ".github\workflows"
        New-Item -ItemType Directory -Force -Path $ghDir | Out-Null
        Copy-Item (Join-Path $VaultRoot "templates\cicd\unity-ci.yml") (Join-Path $ghDir "unity-ci.yml") -Force
        Write-Host "[INFO] Unity 6 dung chung voi plugin global 'using-unity' da cai san." -ForegroundColor Yellow
    }
    "phaser" {
        Copy-Item (Join-Path $VaultRoot "catalog\engine-packs\phaser-web\AGENTS.md") (Join-Path $ProjectPath "AGENTS.md") -Force
        $phaserDst = Join-Path $skillsOut "phaser-master"
        Copy-Dir (Join-Path $VaultRoot "catalog\engine-packs\phaser-web\phaser-master") $phaserDst
        $refsOut = Join-Path $phaserDst "references"
        New-Item -ItemType Directory -Force -Path $refsOut | Out-Null
        foreach ($p in @("phaser-core", "phaser-arcade-physics")) {
            $srcFile = Join-Path $UpstreamSkills "web-engines\$p\SKILL.md"
            if (Test-Path $srcFile) {
                Copy-Item $srcFile (Join-Path $refsOut "$p.md") -Force
            }
        }
        Copy-Item (Join-Path $VaultRoot "templates\gitignore\phaser.gitignore") (Join-Path $ProjectPath ".gitignore") -Force
        $ghDir = Join-Path $ProjectPath ".github\workflows"
        New-Item -ItemType Directory -Force -Path $ghDir | Out-Null
        Copy-Item (Join-Path $VaultRoot "templates\cicd\phaser-ci.yml") (Join-Path $ghDir "phaser-ci.yml") -Force
    }
}

# 4. Copy GDD & Spec templates (khong ghi de neu da ton tai)
$gddDst = Join-Path $docsOut "GDD.md"
if (-not (Test-Path $gddDst)) {
    Copy-Item (Join-Path $VaultRoot "templates\docs\GDD_TEMPLATE.md") $gddDst
}
Copy-Item (Join-Path $VaultRoot "templates\specs\FEATURE_SPEC_TEMPLATE.md") (Join-Path $specsOut "_TEMPLATE.md") -Force

# 5. Common docs, production docs, current task va MCP reference (khong ghi de file da co)
$commonDocs = @(
    @{ Dest = "RELEASE_CHECKLIST.md";        Src = "templates\release\RELEASE_CHECKLIST.md" }
    @{ Dest = "ASSET_CREDITS.md";            Src = "templates\release\ASSET_CREDITS.md" }
    @{ Dest = "CHANGELOG.md";                Src = "templates\docs\CHANGELOG_TEMPLATE.md" }
    @{ Dest = "ROADMAP.md";                  Src = "templates\docs\ROADMAP.md" }
    @{ Dest = "BACKLOG.md";                  Src = "templates\docs\BACKLOG.md" }
    @{ Dest = "ARCHITECTURE.md";             Src = "templates\docs\ARCHITECTURE.md" }
    @{ Dest = "STYLE_BIBLE.md";              Src = "templates\docs\STYLE_BIBLE.md" }
    @{ Dest = "qa\QA_MATRIX.md";             Src = "templates\qa\QA_MATRIX.md" }
    @{ Dest = "qa\PLAYTEST_PROTOCOL.md";     Src = "templates\qa\PLAYTEST_PROTOCOL.md" }
    @{ Dest = "qa\PLAYTEST_NOTES.md";        Src = "templates\qa\PLAYTEST_FORM.md" }
    @{ Dest = "marketing\STORE_PAGE.md";     Src = "templates\marketing\STORE_PAGE.md" }
    @{ Dest = "marketing\PRESS_KIT.md";      Src = "templates\marketing\PRESS_KIT.md" }
    @{ Dest = "marketing\TRAILER_BEAT_SHEET.md"; Src = "templates\marketing\TRAILER_BEAT_SHEET.md" }
    @{ Dest = "marketing\LAUNCH_PLAN.md";    Src = "templates\marketing\LAUNCH_PLAN.md" }
    @{ Dest = "legal\LEGAL_CHECKLIST.md";    Src = "templates\legal\LEGAL_CHECKLIST.md" }
    @{ Dest = "legal\EULA.md";               Src = "templates\legal\EULA_TEMPLATE.md" }
    @{ Dest = "legal\PRIVACY_POLICY.md";     Src = "templates\legal\PRIVACY_POLICY_TEMPLATE.md" }
    @{ Dest = "release\STEAM_CHECKLIST.md";  Src = "templates\release\STEAM_CHECKLIST.md" }
    @{ Dest = "release\MOBILE_CHECKLIST.md"; Src = "templates\release\MOBILE_CHECKLIST.md" }
    @{ Dest = "release\POST_LAUNCH.md";      Src = "templates\release\POST_LAUNCH.md" }
    @{ Dest = "analytics\ANALYTICS_PLAN.md"; Src = "templates\analytics\ANALYTICS_PLAN.md" }
)
foreach ($doc in $commonDocs) {
    $dst = Join-Path $docsOut $doc.Dest
    if (-not (Test-Path $dst)) {
        $parent = Split-Path -Parent $dst
        if (-not (Test-Path $parent)) {
            New-Item -ItemType Directory -Force -Path $parent | Out-Null
        }
        Copy-Item (Join-Path $VaultRoot $doc.Src) $dst
    }
}

$currentTaskDst = Join-Path $ProjectPath ".agents\CURRENT_TASK.md"
if (-not (Test-Path $currentTaskDst)) {
    Copy-Item (Join-Path $VaultRoot "templates\agents\CURRENT_TASK.md") $currentTaskDst
}

# Steamworks chi co y nghia voi ban desktop (Godot/Unity), khong copy cho Phaser.
if ($Engine -ne "phaser") {
    $steamDst = Join-Path $docsOut "release\STEAMWORKS_GODOT.md"
    if (-not (Test-Path $steamDst)) {
        Copy-Item (Join-Path $VaultRoot "templates\release\STEAMWORKS_GODOT.md") $steamDst
    }
}

$mcpTemplateDst = Join-Path $ProjectPath ".agents\mcp_config.template.json"
if (-not (Test-Path $mcpTemplateDst)) {
    Copy-Item (Join-Path $VaultRoot "templates\mcp\mcp_config.template.json") $mcpTemplateDst
}

# 5b. Memory files cho session-handoff skill (khong ghi de neu da ton tai)
$decisionsDst = Join-Path $ProjectPath ".agents\DECISIONS.md"
if (-not (Test-Path $decisionsDst)) {
    Copy-Item (Join-Path $VaultRoot "templates\agents\DECISIONS.md") $decisionsDst
}
$ideasDst = Join-Path $ProjectPath ".agents\IDEAS.md"
if (-not (Test-Path $ideasDst)) {
    Copy-Item (Join-Path $VaultRoot "templates\agents\IDEAS.md") $ideasDst
}

# 6. Ghi manifest de theo doi phien ban Vault
$manifest = @{
    vaultVersion  = $VaultVersion
    engine        = $Engine
    dimension     = $Dimension
    genre         = $Genre
    provisionedAt = (Get-Date).ToString("yyyy-MM-ddTHH:mm:ssK")
    vaultPath     = $VaultRoot
} | ConvertTo-Json -Depth 3
Set-Content -Path (Join-Path $ProjectPath ".agents\vault-manifest.json") -Value $manifest -Encoding UTF8

# 7. Khoi tao Git neu chua co
if ((Get-Command "git" -ErrorAction SilentlyContinue) -and (-not (Test-Path (Join-Path $ProjectPath ".git")))) {
    Push-Location $ProjectPath
    git init | Out-Null
    Pop-Location
    Write-Host "[OK] Da khoi tao Git repository." -ForegroundColor Green
}

Write-Host ""
if ($Engine -eq "godot4") {
    Write-Host "[INFO] Skeleton Godot: project.godot, scenes/main.tscn, tests/test_runner.gd, export_presets.cfg" -ForegroundColor Gray
}
Write-Host "[INFO] Docs: docs/RELEASE_CHECKLIST.md, ASSET_CREDITS.md, STYLE_BIBLE.md, CHANGELOG.md, ROADMAP.md, BACKLOG.md, ARCHITECTURE.md" -ForegroundColor Gray
Write-Host "[INFO] Production docs: docs/qa/, docs/marketing/, docs/legal/, docs/release/, docs/analytics/" -ForegroundColor Gray
Write-Host "[INFO] Skill production-disciplines: audio, save, input, UI, performance, QA, release, marketing, legal." -ForegroundColor Gray
Write-Host "[INFO] Tools: tools/i18n/pseudo_localize.py (pseudo-locale), .github/workflows/ (CI theo engine)." -ForegroundColor Gray
if ($Dimension -eq "3d" -or $Dimension -eq "both") {
    Write-Host "[INFO] Blender: tools/blender/cleanup_and_export_glb.py, bake_high_to_low.py, validate_asset.py (QA tris/texture/UV/collider)." -ForegroundColor Gray
}
Write-Host "[INFO] Phien AI moi: doc .agents/CURRENT_TASK.md + AGENTS.md + docs/GDD.md + spec hien tai." -ForegroundColor Gray
Write-Host ""
Write-Host "[DONE] Da tao xong du an chuan Agent-First tai: $ProjectPath" -ForegroundColor Green
Write-Host "Buoc tiep theo: Mo thu muc nay lam Workspace trong Antigravity va chay Prompt 01 (prompts/01-gdd-and-vertical-slice.md)!" -ForegroundColor Cyan
