param([switch]$hygiene)
# Config kit — santé complète (lecture seule, aucun effet de bord)
# Code retour : 0 = tout OK, 1 = au moins un problème.
# -hygiene : scan de tous les fichiers versionnés (lent — quelques minutes sur un
# réseau ; à courir avant commit, pas par défaut).
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$ErrorActionPreference = "SilentlyContinue"
$fails = 0
$rows = @()
function Row($util, $statut, $note) {
    $script:rows += [pscustomobject]@{ Util = $util; Statut = $statut; Note = $note }
    if ($statut -like "❌*") { $script:fails++ }
}
$root = (Resolve-Path (Join-Path $PSScriptRoot "..\..\..\..")).Path
Push-Location $root

# 1. Lanceur
$launcher = "kizuna.win.ps1"
$launcherLegacy = "kizuna.ps1"
if (Test-Path (Join-Path $root $launcher)) {
    Row "Lanceur (kizuna.win.ps1 / okiz)" "✅ présent" ""
} elseif (Test-Path (Join-Path $root $launcherLegacy)) {
    Row "Lanceur (kizuna.win.ps1 / okiz)" "⚠️ legacy seul (kizuna.ps1)" "le renommage .win.ps1 n'est pas en place ici"
} else {
    Row "Lanceur (kizuna.win.ps1 / okiz)" "❌ absent" "attendu à la racine du kit"
}

# 2. Version
$ver = Join-Path $root ".openkizuna.version"
if (Test-Path $ver) {
    Row "Version (.openkizuna.version)" "✅ $(Get-Content $ver -Raw)" ""
} else {
    Row "Version (.openkizuna.version)" "❌ absent" ""
}

# 3. Config machine (3 noms neufs + 3 legacy — gitignorée, machine)
$cfgNames = @(".openkizuna.config","openkizuna.config","openkizuna.config.md",
              ".assistant.config","assistant.config","assistant.config.md")
$found = $cfgNames | Where-Object { Test-Path (Join-Path $root $_) }
if ($found) {
    Row "Config machine" "✅ $($found -join ", ") (hors git)" "wizard : configure.win.ps1"
} else {
    Row "Config machine" "❌ aucune trouvée" "lancer configure.win.ps1 (wizard de 1ʳᵉ config)"
}

# 4. opencode.json (valide JSON)
$oc = Join-Path $root "opencode.json"
if (Test-Path $oc) {
    try {
        $null = Get-Content $oc -Raw | ConvertFrom-Json
        Row "opencode.json (harness)" "✅ JSON valide" "pattern : activation par contexte (tous les MCP disabled à la racine)"
    } catch {
        Row "opencode.json (harness)" "❌ JSON invalide" $_.Exception.Message
    }
} else {
    Row "opencode.json (harness)" "❌ absent" ""
}

# 5. modules.json (valide + compte)
$mj = Join-Path $root "modules.json"
if (Test-Path $mj) {
    try {
        $n = (Get-Content $mj -Raw | ConvertFrom-Json).Count
        Row "modules.json (liste des modules)" "✅ $n modules" ""
    } catch {
        Row "modules.json (liste des modules)" "❌ JSON invalide" $_.Exception.Message
    }
} else {
    Row "modules.json (liste des modules)" "❌ absent" ""
}

# 6. Cache des modules (locale, gitignorée)
$cache = Get-ChildItem (Join-Path $root "modules") -Directory -ErrorAction SilentlyContinue
if ($cache) {
    Row "Cache modules/ (locale)" "✅ $($cache.Count) dossiers" "kizuna.win.ps1 modules"
} else {
    Row "Cache modules/ (locale)" "⚠️ vide / absente" "1ʳᵉ liaison : kizuna.win.ps1 modules"
}

# 7. Skills (compte)
$skills = Get-ChildItem (Join-Path $root ".opencode\skills") -Directory -ErrorAction SilentlyContinue
if ($skills) {
    Row "Skills (.opencode/skills/)" "✅ $($skills.Count) skills" ""
} else {
    Row "Skills (.opencode/skills/)" "❌ dossier absent" ""
}

# 8. Générateur + python
$gen = Join-Path $root "tools\gen_skills.py"
if (Test-Path $gen) {
    $py = & python --version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Row "Générateur de skills (gen_skills.py)" "✅ présent — $py" "python tools/gen_skills.py DEPUIS LA RACINE DU KIT"
    } else {
        Row "Générateur de skills (gen_skills.py)" "⚠️ présent, python introuvable" "installer python ou le PATH"
    }
} else {
    Row "Générateur de skills (gen_skills.py)" "❌ absent" "attendu : tools/gen_skills.py"
}

# 9. Hygiène : zéro chemin machine durci dans les fichiers versionnés (règle 17/12)
#    — seulement avec -hygiene (le scan est lent sur un réseau)
if ($hygiene) {
    $tracked = & git ls-files | Where-Object { $_ -match '\.(md|json|ps1|py|sh)$' }
    $dirty = @()
    foreach ($f in $tracked) {
        $p = Join-Path $root ($f -replace '/','\')
        if (Test-Path $p) {
            $m = Select-String -Path $p -Pattern 'C:[\\/]Users/[A-Za-z0-9._-]'
            if ($m) { $dirty += $f }
        }
    }
    if ($dirty) {
        Row "Hygiène (pas de C:\Users durci)" "❌ $($dirty -join ", ")" "remplacer par ~ ou une clé de config"
    } else {
        Row "Hygiène (pas de C:\Users durci)" "✅ propre ($($tracked.Count) fichiers versionnés)" ""
    }
}

# 10. Repo git
$remote = & git remote get-url origin 2>$null
$porc = & git status --porcelain 2>$null
$dirtyCount = @($porc | Where-Object { $_ -match '\S' }).Count
if ($remote -and $dirtyCount -eq 0) {
    Row "Repo git" "✅ propre — $($remote)" ""
} else {
    if ($remote) {
        Row "Repo git" "⚠️ $dirtyCount changements non commités" "git status"
    } else {
        Row "Repo git" "❌ remote non défini" "git remote"
    }
    if (-not $remote) { $script:fails++ }
}

Pop-Location
$rows | Format-Table -AutoSize | Out-String | Write-Output
exit $fails
