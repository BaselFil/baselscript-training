# build_all.ps1 - one step for the AI reference (FOR_AI = copy of github.com/BaselFil/baselscript-training)
#
#   powershell -NoProfile -ExecutionPolicy Bypass -File C:\baselscript\FOR_AI\tools\build_all.ps1
#
# 1. checks the reference: every link in START.md and manifest.json points to a file that exists
# 2. rebuilds reference/current/ALL_FULL.md and ALL_COMPACT.md from the single files
# 3. FOR_AI is a git working copy of the repository: lists what differs from GitHub;
#    with -Push -Message "..." it commits and pushes (first time: GitHub sign-in in the browser).
#    Without .git it compares through the GitHub API and copies the changed files to ..\FOR_AI_UPLOAD.
# 4. tells when the engine's system/language/*.def differ from reference/language
#
# Rule: knowledge is written only here, in the file where the AI reads it
# (reference/current first). Then this script; then upload. Nothing else.
# Folders "_local" (notes that are not published) are left out.

param([switch]$NoGitHub, [switch]$Push, [string]$Message = 'reference update')
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Console]::OutputEncoding = [Text.Encoding]::UTF8

$Root   = Split-Path $PSScriptRoot -Parent
$Cur    = Join-Path $Root 'reference\current'
$Upload = Join-Path (Split-Path $Root -Parent) 'FOR_AI_UPLOAD'
$Repo   = 'BaselFil/baselscript-training'
$Engine = 'C:\baselscript\system\language'
$utf8   = New-Object Text.UTF8Encoding $false
$problems = 0

function Read-Lf($p) { [IO.File]::ReadAllText($p).Replace("`r`n", "`n") }
function Get-Rel($p) { $p.Substring($Root.Length + 1) }
function Test-Skip($rel) { $rel -match '^(_local|_upload)(\\|$)' }

# ---- 1. links
"== 1. links"
$links = @()
$links += [regex]::Matches((Read-Lf (Join-Path $Cur 'START.md')), 'reference/current/[\w.-]+\.md') | % { $_.Value }
$man = Read-Lf (Join-Path $Root 'reference\manifest.json')
$null = $man | ConvertFrom-Json            # stops here if the JSON is broken
$links += [regex]::Matches($man, '"(reference/[^"]+\.(md|def|json|script))"') | % { $_.Groups[1].Value }
$missing = @($links | Sort-Object -Unique | ? { -not (Test-Path (Join-Path $Root ($_ -replace '/', '\'))) })
foreach ($m in $missing) { "   MISSING: $m"; $problems++ }
"   $(@($links | Sort-Object -Unique).Count) links, missing $($missing.Count)"

# ---- 2. ALL_FULL / ALL_COMPACT
"== 2. collections"
foreach ($all in 'ALL_FULL.md', 'ALL_COMPACT.md') {
    $path = Join-Path $Cur $all
    $old = Read-Lf $path
    $names = [regex]::Matches($old, '(?m)^=== ФАЙЛ (\S+) ===') | % { $_.Groups[1].Value }
    $sb = New-Object Text.StringBuilder
    [void]$sb.Append($old.Substring(0, $old.IndexOf('=== ФАЙЛ')))
    foreach ($n in $names) {
        $f = Join-Path $Cur $n
        if (-not (Test-Path $f)) { "   MISSING part of ${all}: $n"; $problems++; continue }
        [void]$sb.Append("=== ФАЙЛ $n ===`n`n" + (Read-Lf $f).Trim() + "`n`n`n")
    }
    $new = $sb.ToString().TrimEnd() + "`n"
    if ($new -ne $old) { [IO.File]::WriteAllText($path, $new, $utf8); "   $all rebuilt ($($names.Count) files)" }
    else { "   $all up to date" }
    if ($all -eq 'ALL_FULL.md') {
        $out = @(Get-ChildItem $Cur -Filter *.md | % Name | ? { $_ -notmatch '^(ALL_|00_INDEX)' -and $_ -notin $names })
        foreach ($o in $out) { "   NOTE: $o is not in ALL_FULL.md (add a line '=== ФАЙЛ $o ===' there to include it)" }
    }
}

# ---- 3. GitHub
"== 3. GitHub"
$Git = 'C:\Program Files\Microsoft Visual Studio\2022\Community\Common7\IDE\CommonExtensions\Microsoft\TeamFoundation\Team Explorer\Git\cmd\git.exe'
if (Get-Command git -ErrorAction SilentlyContinue) { $Git = 'git' }
if ($NoGitHub) { "   skipped" }
elseif (Test-Path (Join-Path $Root '.git')) {
    # FOR_AI is a git working copy: the changed files are simply what git sees
    $st = @(& $Git -C $Root status --short)
    if (-not $st.Count) { "   everything is on GitHub" }
    else {
        $st | % { "   $_" }
        if ($Push) {
            & $Git -C $Root pull --quiet --rebase --autostash
            if ($LASTEXITCODE) { "   PULL FAILED: someone changed GitHub; nothing pushed"; exit 1 }
            & $Git -C $Root add -A
            & $Git -C $Root commit --quiet -m $Message
            & $Git -C $Root push --quiet
            if ($LASTEXITCODE) { "   PUSH FAILED"; exit 1 }
            "   -> pushed to GitHub: $Message"
        }
        else { "   -> $($st.Count) changes; run with -Push -Message ""..."" to publish them" }
    }
}
else {
    $tree = (Invoke-RestMethod "https://api.github.com/repos/$Repo/git/trees/main?recursive=1" -Headers @{ 'User-Agent' = 'build-all' } -TimeoutSec 30).tree | ? type -eq 'blob'
    $remote = @{}; foreach ($e in $tree) { $remote[$e.path] = $e.sha }
    $sha1 = [Security.Cryptography.SHA1]::Create()
    $changed = @()
    $local = @{}
    foreach ($f in Get-ChildItem $Root -Recurse -File) {
        $rel = Get-Rel $f.FullName
        if (Test-Skip $rel) { continue }
        $key = $rel -replace '\\', '/'
        $local[$key] = 1
        $b = [IO.File]::ReadAllBytes($f.FullName)
        $h = [Text.Encoding]::ASCII.GetBytes("blob $($b.Length)`0")
        $sha = -join ($sha1.ComputeHash([byte[]]($h + $b)) | % { $_.ToString('x2') })
        if (-not $remote.ContainsKey($key)) { $changed += [pscustomobject]@{ rel = $rel; what = 'new' } }
        elseif ($remote[$key] -ne $sha) { $changed += [pscustomobject]@{ rel = $rel; what = 'changed' } }
    }
    $gone = @($remote.Keys | ? { -not $local.ContainsKey($_) } | Sort-Object)
    if (Test-Path $Upload) {
        if (-not (Test-Path (Join-Path $Upload '.made_by_build_all'))) { throw "$Upload exists and was not made by this script" }
        Remove-Item $Upload -Recurse -Force
    }
    if ($changed.Count) {
        New-Item -ItemType Directory $Upload | Out-Null
        [IO.File]::WriteAllText((Join-Path $Upload '.made_by_build_all'), "made $(Get-Date -Format s); do not upload this file`n", $utf8)
        foreach ($c in $changed | Sort-Object rel) {
            $d = Join-Path $Upload $c.rel
            New-Item -ItemType Directory -Force (Split-Path $d) | Out-Null
            Copy-Item (Join-Path $Root $c.rel) $d
            "   $($c.what.PadRight(7)) $($c.rel -replace '\\','/')"
        }
        "   -> $($changed.Count) files in $Upload : upload them to GitHub with the same paths"
    }
    else { "   everything is on GitHub" }
    foreach ($g in $gone) { "   only on GitHub: $g (delete it there, or take it back here)" }
}

# ---- 4. engine definitions
"== 4. engine"
foreach ($d in Get-ChildItem (Join-Path $Root 'reference\language') -Filter *.def) {
    $e = Join-Path $Engine $d.Name
    if ((Test-Path $e) -and (Get-FileHash $e).Hash -ne (Get-FileHash $d.FullName).Hash) {
        "   $($d.Name) differs from $e (check whether the reference must follow the engine)"
    }
}

if ($problems) { "== $problems problem(s)"; exit 1 } else { "== ok" }
