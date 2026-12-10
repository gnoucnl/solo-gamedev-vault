<#
.SYNOPSIS
  Kiem tra tinh nhat quan cua vault: version, link gay, frontmatter skill, file nguon provisioning, so prompt.
  Chay truoc khi commit/push de tranh loi "doc noi mot dang, script noi mot neo".

.PARAMETER SkipLinks
  Bo qua buoc quet link markdown (nhanh hon khi chi can check version).

.PARAMETER Quiet
  Chi in loi va canh bao, khong in danh sach PASS.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\scripts\05-verify-vault.ps1

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\scripts\05-verify-vault.ps1 -SkipLinks
#>

param(
    [switch]$SkipLinks,
    [switch]$Quiet
)

$ErrorActionPreference = "Stop"
$VaultRoot = Split-Path -Parent $PSScriptRoot
Push-Location $VaultRoot
try {
    $script:Failures = New-Object System.Collections.Generic.List[string]
    $script:Warnings = New-Object System.Collections.Generic.List[string]
    $script:Passes = New-Object System.Collections.Generic.List[string]

    function Add-Pass($msg) { $script:Passes.Add($msg); if (-not $Quiet) { Write-Host "  [OK]   $msg" -ForegroundColor DarkGreen } }
    function Add-Warn($msg) { $script:Warnings.Add($msg); Write-Host "  [WARN] $msg" -ForegroundColor Yellow }
    function Add-Fail($msg) { $script:Failures.Add($msg); Write-Host "  [FAIL] $msg" -ForegroundColor Red }

    function Get-RelPath($full) { $full.Replace($VaultRoot + [IO.Path]::DirectorySeparatorChar, "").Replace("\", "/") }

    # ---------------------------------------------------------------- 1. VERSION
    Write-Host "`n[1/6] Version consistency" -ForegroundColor Cyan

    $provisionPath = Join-Path $PSScriptRoot "02-provision-project.ps1"
    $provisionText = Get-Content $provisionPath -Raw
    if ($provisionText -match '\$VaultVersion\s*=\s*"([0-9]+\.[0-9]+\.[0-9]+)"') {
        $version = $Matches[1]
        Add-Pass "02-provision-project.ps1: vaultVersion = $version"
    } else {
        Add-Fail "02-provision-project.ps1: khong tim thay `$VaultVersion"
        $version = $null
    }

    if ($version) {
        # Moi file .md o goc + playbooks phai dung version hien tai neu co nhac toi.
        $versionDocs = @("README.md", "AI_AGENT_BOOTSTRAP.md") +
            (Get-ChildItem "playbooks" -Filter *.md -File -ErrorAction SilentlyContinue | ForEach-Object { "playbooks/$($_.Name)" })
        foreach ($doc in $versionDocs) {
            if (-not (Test-Path $doc)) { continue }
            $text = Get-Content $doc -Raw
            $mentions = [regex]::Matches($text, '\b([0-9]+\.[0-9]+\.[0-9]+)\b') |
                Where-Object { $_.Groups[1].Value -match '^1\.' } |
                ForEach-Object { $_.Groups[1].Value } |
                Select-Object -Unique
            $stale = $mentions | Where-Object { $_ -ne $version }
            if ($stale) {
                Add-Warn "$doc nhac version khac: $($stale -join ', ') (hien tai $version)"
            } else {
                Add-Pass "$doc khong co version lech"
            }
        }

        $changelog = Get-Content "CHANGELOG.md" -Raw
        if ($changelog -match '(?m)^##\s*\[([0-9]+\.[0-9]+\.[0-9]+)\]') {
            if ($Matches[1] -eq $version) {
                Add-Pass "CHANGELOG.md: muc moi nhat la $version"
            } else {
                Add-Fail "CHANGELOG.md: muc moi nhat $($Matches[1]) nhung vaultVersion = $version"
            }
        } else {
            Add-Fail "CHANGELOG.md: khong tim thay muc '## [x.y.z]'"
        }
    }

    # ---------------------------------------------------------------- 2. SKILLS
    Write-Host "`n[2/6] Skill frontmatter & references" -ForegroundColor Cyan

    $skillFiles = Get-ChildItem "catalog" -Recurse -Filter "SKILL.md" -File -ErrorAction SilentlyContinue
    if (-not $skillFiles) {
        Add-Fail "Khong tim thay SKILL.md nao trong catalog/"
    }
    foreach ($skill in $skillFiles) {
        $rel = Get-RelPath $skill.FullName
        $text = Get-Content $skill.FullName -Raw
        if ($text -notmatch '(?s)^---\s*(.*?)\s*---') {
            Add-Fail "${rel}: thieu frontmatter YAML"
            continue
        }
        $front = $Matches[1]
        if ($front -notmatch '(?m)^name:\s*\S+') { Add-Fail "${rel}: frontmatter thieu 'name:'" }
        if ($front -notmatch '(?m)^description:\s*\S+') { Add-Fail "${rel}: frontmatter thieu 'description:'" }

        if ($front -match '(?m)^name:\s*["'']?([A-Za-z0-9_-]+)') {
            $declared = $Matches[1]
            $folder = Split-Path $skill.DirectoryName -Leaf
            if ($declared -ne $folder) {
                Add-Warn "${rel}: name '$declared' khac ten thu muc '$folder'"
            }
        }

        # Moi references/xxx.md duoc nhac trong SKILL.md phai ton tai.
        # Ngoai le: engine-pack (godot4-master, phaser-master) duoc bom reference tu upstream
        # luc provisioning, nen kiem tra nguon upstream thay vi trong vault.
        $refDir = Join-Path $skill.DirectoryName "references"
        $mentioned = [regex]::Matches($text, 'references/([A-Za-z0-9._-]+\.md)') |
            ForEach-Object { $_.Groups[1].Value } | Select-Object -Unique
        $upstreamSkills = Join-Path $VaultRoot "upstream\awesome-gamedev-agent-skills\skills"
        $isEnginePack = $rel -like "catalog/engine-packs/*"
        foreach ($ref in $mentioned) {
            if (Test-Path (Join-Path $refDir $ref)) { continue }
            if ($isEnginePack) {
                $engineSub = if ($rel -like "*godot4*") { "godot" } elseif ($rel -like "*phaser*") { "web-engines" } else { $null }
                $refName = $ref -replace '\.md$', ''
                if ($engineSub) {
                    $upstreamFile = Join-Path $upstreamSkills "$engineSub\$refName\SKILL.md"
                    if (Test-Path $upstreamFile) { continue }
                    if (-not (Test-Path $upstreamSkills)) { Add-Warn "${rel}: bo qua kiem tra references/$ref (chua co upstream/)" ; continue }
                    Add-Fail "${rel}: references/$ref khong co trong vault lan upstream ($engineSub/$refName)"
                    continue
                }
                Add-Warn "${rel}: references/$ref duoc bom luc provisioning, khong kiem tra duoc"
                continue
            }
            Add-Fail "${rel}: nhac references/$ref nhung file khong ton tai"
        }
        if (Test-Path $refDir) {
            $onDisk = Get-ChildItem $refDir -Filter *.md -File | ForEach-Object { $_.Name }
            $orphan = $onDisk | Where-Object { $mentioned -notcontains $_ }
            if ($orphan) {
                Add-Warn "${rel}: reference khong duoc nhac trong SKILL.md: $($orphan -join ', ')"
            }
        }
    }
    if ($skillFiles) { Add-Pass "$($skillFiles.Count) skill co frontmatter hop le (kiem tra chi tiet o tren)" }

    # ---------------------------------------------------------------- 3. PROMPTS
    Write-Host "`n[3/6] Prompt numbering" -ForegroundColor Cyan

    $prompts = Get-ChildItem "prompts" -Filter "*.md" -File -ErrorAction SilentlyContinue
    if (-not $prompts) {
        Add-Warn "Khong co file prompt nao"
    } else {
        $numbers = foreach ($p in $prompts) {
            if ($p.Name -match '^(\d{2})-') { [int]$Matches[1] } else { Add-Warn "prompts/$($p.Name): ten file khong theo mau NN-ten.md" }
        }
        $sorted = $numbers | Sort-Object -Unique
        $expected = 1..($sorted | Measure-Object -Maximum).Maximum
        $missing = $expected | Where-Object { $sorted -notcontains $_ }
        if ($missing) {
            Add-Fail "prompts/ thieu so: $($missing -join ', ')"
        } else {
            Add-Pass "prompts/ lien tuc 01..$($sorted[-1])"
        }
        if (($sorted -join ",") -ne ($numbers -join ",")) {
            Add-Warn "prompts/ khong duoc liet ke theo thu tu tang dan"
        }
    }

    # ---------------------------------------------------------------- 4. PROVISION SOURCES
    Write-Host "`n[4/6] Provisioning source paths" -ForegroundColor Cyan

    $pathPattern = '"(templates|catalog|blender-scripts|playbooks|upstream)[^"]*"'
    $declaredPaths = [regex]::Matches($provisionText, $pathPattern) |
        ForEach-Object { $_.Value.Trim('"') } |
        ForEach-Object { $_ -replace '\\\*$', '' } |
        ForEach-Object { $_ -replace '\\$', '' } |
        Select-Object -Unique

    $checked = 0
    foreach ($p in $declaredPaths) {
        if ($p -match '\$' -or $p -match '\*') { continue }
        if ($p -match '^(upstream)') { continue }  # upstream khong bat buoc co
        $checked++
        if (-not (Test-Path $p)) {
            Add-Fail "02-provision-project.ps1 tham chieu khong ton tai: $p"
        }
    }
    if ($checked -gt 0) { Add-Pass "$checked duong dan nguon trong script provisioning deu ton tai" }

    # Docs list trong $commonDocs: dam bao moi Src co that.
    $srcMatches = [regex]::Matches($provisionText, 'Src\s*=\s*"([^"]+)"')
    foreach ($m in $srcMatches) {
        if (-not (Test-Path $m.Groups[1].Value)) {
            Add-Fail "02-provision-project.ps1: Src khong ton tai: $($m.Groups[1].Value)"
        }
    }
    if ($srcMatches.Count -gt 0) { Add-Pass "$($srcMatches.Count) template Src trong `$commonDocs deu ton tai" }

    # ---------------------------------------------------------------- 5. LINKS
    if (-not $SkipLinks) {
        Write-Host "`n[5/6] Markdown links" -ForegroundColor Cyan
        $mdFiles = Get-ChildItem -Recurse -Filter *.md -File |
            Where-Object { $_.FullName -notmatch '[\\/](\.git|node_modules|upstream)[\\/]' }
        $linkCount = 0
        $brokenCount = 0
        foreach ($md in $mdFiles) {
            $text = Get-Content $md.FullName -Raw
            $matches = [regex]::Matches($text, '\]\(([^)]+)\)')
            foreach ($m in $matches) {
                $target = $m.Groups[1].Value.Trim()
                if ($target -match '^(https?:|mailto:|#|tel:)') { continue }
                $target = ($target -split '#')[0].Trim()
                if (-not $target) { continue }
                if ($target -match '^<(.+)>$') { $target = $Matches[1] }
                $decoded = [Uri]::UnescapeDataString($target)
                $linkCount++
                $resolved = if ($decoded.StartsWith("/")) { Join-Path $VaultRoot $decoded.TrimStart("/") } else { Join-Path $md.DirectoryName $decoded }
                if (-not (Test-Path $resolved)) {
                    $brokenCount++
                    Add-Fail "$(Get-RelPath $md.FullName) -> link gay: $target"
                }
            }
        }
        Add-Pass "da kiem tra $linkCount link noi bo trong $($mdFiles.Count) file markdown"
    } else {
        Write-Host "`n[5/6] Markdown links (bo qua)" -ForegroundColor DarkGray
    }

    # ---------------------------------------------------------------- 6. GIT HYGIENE
    Write-Host "`n[6/6] Git hygiene" -ForegroundColor Cyan
    if (Test-Path ".git") {
        $tracked = git ls-files "upstream" 2>$null
        if ($tracked) {
            Add-Fail "upstream/ dang bi track trong Git ($(($tracked | Measure-Object).Count) file) - phai nam trong .gitignore"
        } else {
            Add-Pass "upstream/ khong bi track"
        }
        $secretCandidates = git ls-files 2>$null | Where-Object { $_ -match '(^|/)(\.env|.*\.pem|.*\.key|id_rsa)$' }
        if ($secretCandidates) {
            Add-Fail "Co file co the chua secret dang track: $($secretCandidates -join ', ')"
        } else {
            Add-Pass "khong thay file secret pho bien bi track"
        }
    } else {
        Add-Warn "Khong phai Git repo - bo qua kiem tra Git"
    }

    # ---------------------------------------------------------------- SUMMARY
    Write-Host "`n=== SUMMARY ===" -ForegroundColor Cyan
    if (-not $Quiet) { Write-Host "PASS: $($script:Passes.Count)" -ForegroundColor Green }
    Write-Host "WARN: $($script:Warnings.Count)" -ForegroundColor Yellow
    Write-Host "FAIL: $($script:Failures.Count)" -ForegroundColor Red

    if ($script:Failures.Count -gt 0) {
        Write-Host "`nVault CHUA dat. Sua cac muc [FAIL] o tren." -ForegroundColor Red
        exit 1
    }
    if ($script:Warnings.Count -gt 0) {
        Write-Host "`nVault dat, con canh bao (khong chan commit)." -ForegroundColor Yellow
    } else {
        Write-Host "`nVault sach." -ForegroundColor Green
    }
} finally {
    Pop-Location
}
