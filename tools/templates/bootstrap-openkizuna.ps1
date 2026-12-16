# bootstrap.ps1 - BOOTSTRAP v2 (WP-0025 / WP-0118, decisions 15/12 D4/D7/D8) - NATIF (sans IA, sans dependance)
# OpenKizuna, votre auxiliaire de gestion de votre activite - le bootstrap est le script de
# survie d'un workspace mince : il tourne SANS le kit (bundle), il ne fait qu'etablir le lien
# (pointer / chercher / installer) et mettre la couche IA EN PLACE (pas la lancer).
#
# Contrat de boucle (D7, 15/12) : clear -> etat -> menu -> choix -> explication -> action
# -> resultat -> retour menu. Apres CHAQUE action, l'ecran est re-claire et l'ETAT RE-
# AFFICHE (le nouvel etat), 1 ecran a la fois (pagination, jamais de long defilement).
# Pedagogie (D6) : chaque action s'ouvre sur son panneau d'explication avant la confirmation.
# Le harness est un SLOT (D4) : l'affichage est une seule ligne "harness : opencode (...)"
# (opencode = un harnais possible, pas le seul).
#
# L'emplacement du bundle est ecrit dans <dossier-kit>/registry/connexions.local.md (machine,
# gitignoree). Jamais d'ecrasement : seule la ligne assistant_local de la config machine
# (et les fichiers ABSENTS du harness) sont ecrits.
$ErrorActionPreference = "Stop"
$proj = $PSScriptRoot

# --- Helpers ------------------------------------------------------------------
function Read-ConfLine([string]$file, [string]$key) {
  if (-not (Test-Path $file)) { return "" }
  foreach ($l in (Get-Content $file -Encoding UTF8)) {
    if ($l -match '^\s*' + [regex]::Escape($key) + '\s*:\s*(.+)$') { return $Matches[1].Trim() }
  }
  return ""
}

# Lit une ligne (Read-Host, tolere la fin d'entree : flag $script:InputEof).
function Read-Line {
  $v = $null
  try { $v = Read-Host } catch { $script:InputEof = $true; $v = $null }
  if ($null -eq $v) { return "" }
  return $v
}

# Fin d'entree sur un stdin REDIRIGE (test script, pipe) : sous PS 5.1, Read-Host renvoie
# "" en boucle sans lever d'exception, et EndOfStream LANCE une exception sur un flux de
# console redirige. Le signal fiable est Peek() == -1 (fin du flux).
# Terminal interactif (IsInputRedirected = false) : toujours false, le comportement est intact.
function Test-InputEof {
  try {
    if ([Console]::IsInputRedirected -and ([Console]::In.Peek() -eq -1)) { return $true }
  } catch { }
  return $false
}

# Ecrit/remplace la ligne "key: value" dans une config (zero ecrasement : les autres lignes intactes).
function Set-ConfLine([string]$file, [string]$key, [string]$value) {
  $utf8 = New-Object System.Text.UTF8Encoding($false)
  $lines = @()
  if (Test-Path $file) { $lines = @(Get-Content $file -Encoding UTF8) }
  $done = $false
  for ($i = 0; $i -lt $lines.Count; $i++) {
    if ($lines[$i] -match '^\s*' + [regex]::Escape($key) + '\s*:') { $lines[$i] = "${key}: $value"; $done = $true }
  }
  if (-not $done) { $lines += "${key}: $value" }
  [System.IO.File]::WriteAllLines($file, $lines, $utf8)
}

# Clear defensif (pattern 10/12 : certains hosts refusent Clear - bandeau sans clear en cas d'echec).
function Clear-Screen {
  try { [Console]::Clear() } catch { Write-Host "" }
}

# Annonce + confirmation (o/n). Retourne un bool.
function Confirm-Action([string]$what) {
  Write-Host ""
  Write-Host "Action a effectuer :"
  Write-Host "  $what"
  Write-Host ""
  Write-Host "  proceder ? (o/n) " -NoNewline
  $a = (Read-Line).Trim().ToLower()
  return ($a -eq "o" -or $a -eq "oui" -or $a -eq "yes" -or $a -eq "y")
}

# --- Etat (detection, lecture seule) -------------------------------------------
# Multi-noms (WP-0112, 12/12) : le 1er registry existant gagne (_openkizuna / _meta / _projet).
$mf = "_openkizuna"
foreach ($mn in @("_openkizuna","_meta","_projet")) {
  if (Test-Path (Join-Path $proj "$mn/registry/connexions.md")) { $mf = $mn; break }
}
$shared = Join-Path $proj "$mf/registry/connexions.md"
$localf = Join-Path $proj "$mf/registry/connexions.local.md"
$mfCfg = Read-ConfLine $shared "meta_folder"
if ($mfCfg -ne "") {
  $shared = Join-Path $proj "$mfCfg/registry/connexions.md"
  $localf = Join-Path $proj "$mfCfg/registry/connexions.local.md"
}
$script:InputEof = $false
$gitUrl = ""
$ref = "latest"
$localPath = ""

# Re-lit l'etat depuis le disque a chaque passe de la boucle (l'action pointer
# ecrit assistant_local : sans re-lecture, l'etat resterait ancien toute la session).
function Read-State {
  $script:gitUrl = Read-ConfLine $shared "assistant_git"
  $script:ref = Read-ConfLine $shared "assistant_ref"
  if ($script:ref -eq "") { $script:ref = "latest" }
  $script:localPath = Read-ConfLine $localf "assistant_local"
}
Read-State

# Un bundle valide = un dossier avec kizuna.win.ps1 / kizuna.ps1 (shim) / kizuna.sh + le marqueur .openkizuna.version.
function Test-BundleRaw([string]$b) {
  if ([string]::IsNullOrWhiteSpace($b)) { return $false }
  $hasEngine = (Test-Path (Join-Path $b "kizuna.win.ps1")) -or (Test-Path (Join-Path $b "kizuna.ps1")) -or (Test-Path (Join-Path $b "kizuna.sh")) -or (Test-Path (Join-Path $b "assistant.ps1")) -or (Test-Path (Join-Path $b "assistant.sh"))
  $hasMarker = (Test-Path (Join-Path $b ".openkizuna.version")) -or (Test-Path (Join-Path $b ".assistant.version"))
  return ($hasEngine -and $hasMarker)
}

# Resout le moteur effectif (racine du bundle, ou versions/<ref> si assistant_ref != latest).
function Resolve-Engine([string]$b) {
  if (-not (Test-BundleRaw $b)) { return $null }
  if ($ref -ne "latest" -and (Test-Path (Join-Path $b "versions"))) { $b = Join-Path $b "versions/$ref" }
  if (Test-BundleRaw $b) { return $b }
  return $null
}

function Get-BundleVersion([string]$b) {
  if (Test-Path (Join-Path $b ".openkizuna.version")) { $v = (Get-Content (Join-Path $b ".openkizuna.version") -TotalCount 1).Trim() }
  else { $v = (Get-Content (Join-Path $b ".assistant.version") -TotalCount 1).Trim() }
  return $v
}

# L'etat DETECTE (lecture seule) - D4 : le harness est UNE ligne (slot : opencode = une instance).
function Show-State {
  Write-Host ""
  Write-Host "Etat detecte (lecture seule) :"
  Write-Host ("  - config partagee : {0}" -f $shared)
  Write-Host ("      assistant_git : {0}" -f $(if ($gitUrl -eq "") { "(non defini)" } else { $gitUrl }))
  Write-Host ("      assistant_ref : {0}" -f $ref)
  if (Test-BundleRaw $localPath) {
    Write-Host ("  - openkizuna    : present (version {0})" -f (Get-BundleVersion $localPath))
    Write-Host ("      assistant_local : {0}" -f $localPath)
  } else {
    Write-Host "  - openkizuna    : NON detecte sur cette machine"
    Write-Host ("      assistant_local : {0}" -f $(if ($localPath -eq "") { "(non defini)" } else { "$localPath (invalide)" }))
  }
  $bin = "present"
  if (-not (Get-Command opencode -ErrorAction SilentlyContinue)) { $bin = "ABSENT" }
  $dep = "deploye dans le workspace"
  if (-not (Test-Path (Join-Path $proj ".opencode/agent/openkizuna-projet.md"))) { $dep = "absent dans le workspace" }
  Write-Host ("  - harness       : opencode (binaire {0}) - {1}" -f $bin, $dep)
}

# --- Actions -------------------------------------------------------------------

# 1) POINTER - l'utilisateur donne l'emplacement du bundle (validation, ecriture config machine).
function Act-Pointer([string]$chemin) {
  if ([string]::IsNullOrWhiteSpace($chemin)) { Write-Host "Usage : bootstrap.ps1 pointer <chemin>"; return }
  if (-not (Test-Path $chemin)) { Write-Host "Chemin inexistant : $chemin"; return }
  if (-not (Test-BundleRaw $chemin)) {
    Write-Host "Bundle openkizuna non detecte dans : $chemin"
    Write-Host "  (le dossier doit contenir kizuna.win.ps1 / kizuna.ps1 ou kizuna.sh + le marqueur .openkizuna.version)"
    return
  }
  if (Confirm-Action "Definir l'emplacement d'openkizuna (le bundle) : $chemin`n  (ecrit dans $localf - config machine, gitignoree)") {
    Set-ConfLine $localf "assistant_local" $chemin
    Write-Host "Fait : assistant_local -> $chemin"
  }
}

# 2) CHERCHER - recherche du marqueur .openkizuna.version (ou .assistant.version, legacy) dans les dossiers indiques (pas de scan de disque entier).
function Act-Chercher([string[]]$dirs) {
  if ($null -eq $dirs -or $dirs.Count -eq 0) { Write-Host "Usage : bootstrap.ps1 chercher <dossier...>"; return }
  $cands = @()
  foreach ($d in $dirs) {
    if ([string]::IsNullOrWhiteSpace($d)) { continue }
    if (-not (Test-Path $d)) { Write-Host "(dossier inexistant : $d)"; continue }
    $m = @(Get-ChildItem -Path $d -Recurse -Depth 3 -Include ".openkizuna.version", ".assistant.version" -Force -ErrorAction SilentlyContinue)
    foreach ($x in $m) {
      $root = $x.Directory.FullName
      if ((Test-BundleRaw $root) -and -not ($cands -contains $root)) { $cands += $root }
    }
  }
  if ($cands.Count -eq 0) {
    Write-Host "Rien trouve (aucun marqueur .openkizuna.version dans les dossiers indiques)."
    return
  }
  if ($cands.Count -eq 1) { Act-Pointer $cands[0]; return }
  Write-Host ""
  Write-Host ("Candidats ({0}) :" -f $cands.Count)
  for ($i = 0; $i -lt $cands.Count; $i++) { Write-Host ("  {0}) {1}" -f ($i + 1), $cands[$i]) }
  Write-Host "  Emplacement a definir (numero) : " -NoNewline
  $c = (Read-Line).Trim()
  if ($c -match '^\d+$' -and ([int]$c -ge 1) -and ([int]$c -le $cands.Count)) { Act-Pointer $cands[[int]$c - 1] }
  else { Write-Host "Annule." }
}

# 3) INSTALLER - git clone du repo openkizuna (assistant_git de la config partagee), puis le definit.
function Act-Installer([string]$dossier) {
  if ($gitUrl -eq "") {
    Write-Host "Pas de assistant_git dans la config partagee : $shared"
    Write-Host "  -> utiliser pointer (si le bundle est deja sur cette machine) ou chercher (pour le trouver sur disque)."
    return
  }
  if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "git est requis pour installer le bundle (l'installer, ou utiliser pointer / chercher)."
    return
  }
  if ([string]::IsNullOrWhiteSpace($dossier)) {
    $parent = Split-Path $proj -Parent
    $repo = (Split-Path $gitUrl -Leaf).Replace(".git", "")
    $dossier = Join-Path $parent $repo
  }
  $mode = "clone"
  if (Test-Path (Join-Path $dossier ".git")) { $mode = "mise a jour (git pull du clone existant)" }
  if (Confirm-Action "Installer le bundle openkizuna : git $mode`n  depuis : $gitUrl`n  vers   : $dossier`n  puis le definir comme emplacement du bundle (assistant_local)") {
    $ok = $false
    if (Test-Path (Join-Path $dossier ".git")) { & git -C $dossier pull; $ok = ($LASTEXITCODE -eq 0) }
    else { & git clone $gitUrl $dossier; $ok = ($LASTEXITCODE -eq 0) }
    if (-not $ok) { Write-Host "git a echoue - rien n'a ete modifie dans la config."; return }
    if (Test-BundleRaw $dossier) {
      Set-ConfLine $localf "assistant_local" $dossier
      Write-Host "Fait : bundle installe -> $dossier"
    } else {
      Write-Host "Le dossier $dossier ne ressemble pas a un bundle openkizuna (kizuna.win.ps1/kizuna.ps1/.sh + .openkizuna.version manquants)."
    }
  }
}

# Deploie le harness opencode du workspace depuis le bundle (zero ecrasement).
# Retourne la liste des chemins ajoutes (relatifs au workspace).
function Deploy-Harness([string]$bundle) {
  $utf8 = New-Object System.Text.UTF8Encoding($false)
  $added = @()
  foreach ($sub in @("agent","command")) {
    $src = Join-Path $bundle ".opencode/$sub"
    if (-not (Test-Path $src)) { continue }
    $dst = Join-Path $proj ".opencode/$sub"
    if (-not (Test-Path $dst)) { New-Item -ItemType Directory -Force -Path $dst | Out-Null }
    $srcLen = $src.Length
    $missing = @(Get-ChildItem $src -File -Recurse | Where-Object { -not (Test-Path (Join-Path $dst $_.FullName.Substring($srcLen + 1))) })
    foreach ($m in $missing) {
      $rel = $m.FullName.Substring($srcLen + 1)
      $mdst = Join-Path $dst $rel
      $mdir = Split-Path $mdst -Parent
      if (-not (Test-Path $mdir)) { New-Item -ItemType Directory -Force -Path $mdir | Out-Null }
      Copy-Item $m.FullName $mdst
      $added += ".opencode/$sub/$rel"
    }
  }
  $ocJson = Join-Path $proj "opencode.json"
  if (-not (Test-Path $ocJson)) {
    $bs = $bundle -replace '\\','/'
    # Idem kizuna.win.ps1 : les 2 lignes a concat se pre-computent en etats 1-ligne
    # (sur cette machine, le parser PS casse un "+" a l'interieur d'un array multi-elements).
    $li = '  "instructions": ["' + $bs + '/AGENT-projet.md", "projet.md"],'
    $ls = '  "skills": ["' + $bs + '/.opencode/skills"]'
    $jl = @('{',
      '  "$schema": "https://opencode.ai/config.json",',
      '  "default_agent": "openkizuna-projet",',
      $li,
      $ls,
      '}')
    [System.IO.File]::WriteAllText($ocJson, (($jl -join "`n") + "`n"), $utf8)
    $added += "opencode.json"
  }
  $gi = Join-Path $proj ".gitignore"
  if (-not (Test-Path $gi)) {
    $gf = Join-Path $bundle "tools/templates/gitignore-projet.md"
    if (Test-Path $gf) { Copy-Item $gf $gi; $added += ".gitignore" }
  } else {
    $c = [System.IO.File]::ReadAllText($gi, [System.Text.Encoding]::UTF8)
    $addl = @()
    if ($c -notmatch '(?m)^[ \t]*\.opencode/') { $addl += ".opencode/" }
    if ($c -notmatch ('(?m)^[ \t]*' + [regex]::Escape("$mf/registry/connexions.local.md"))) { $addl += "$mf/registry/connexions.local.md" }
    if ($addl.Count -gt 0) {
      [System.IO.File]::WriteAllText($gi, ($c.TrimEnd("`r","`n") + "`r`n" + ($addl -join "`r`n") + "`r`n"), $utf8)
      $added += ".gitignore (append)"
    }
  }
  return $added
}

# 4) HARNESS (opencode) - D4 : le slot de la couche IA. Le bootstrap la MET EN PLACE,
# il ne la LANCE PAS (apres : "opencode" dans le workspace).
function Act-Harness {
  Write-Host ""
  Write-Host "--- harness : opencode (la couche IA) ---"
  # a) le binaire
  if (-not (Get-Command opencode -ErrorAction SilentlyContinue)) {
    Write-Host "  opencode (binaire) : ABSENT."
    if (Get-Command npm -ErrorAction SilentlyContinue) {
      if (Confirm-Action "Installer opencode : npm install -g opencode-ai") {
        & npm install -g opencode-ai
        if (Get-Command opencode -ErrorAction SilentlyContinue) { Write-Host "  opencode installe." }
        else { Write-Host "  opencode toujours absent (PATH ?) - re-executer cette etape apres redemarrage du terminal." }
      }
    } else {
      Write-Host "  npm non detecte non plus : installer opencode manuellement (https://opencode.ai), puis re-executer cette etape."
    }
  } else {
    Write-Host "  opencode (binaire) : present."
  }
  # b) le bundle doit etre en place
  $engine = Resolve-Engine $localPath
  if ($null -eq $engine) {
    Write-Host "  Le bundle n'est pas encore en place : pointer / chercher / installer d'abord (actions 1-3)."
    return
  }
  # c) le harness
  $ha = Test-Path (Join-Path $proj ".opencode/agent/openkizuna-projet.md")
  $hj = Test-Path (Join-Path $proj "opencode.json")
  if ($ha -and $hj) {
    Write-Host "  Harness : deja deploye (.opencode/ + opencode.json) - rien a ajouter."
    return
  }
  Write-Host "  A deposer (zero ecrasement) :"
  if (-not $ha) { Write-Host "    + .opencode/agent/ + .opencode/command/  (copies du bundle)" }
  if (-not $hj) { Write-Host "    + opencode.json  (instructions -> AGENT-projet.md du bundle + projet.md)" }
  Write-Host "    + .gitignore  (lignes machine, en append)"
  if (Confirm-Action "Deployer le harness opencode dans le workspace") {
    $added = @(Deploy-Harness $engine)
    foreach ($a in $added) { Write-Host ("    + {0}" -f $a) }
    Write-Host "  Harness deploye - la couche IA est EN PLACE (demarrer ensuite : opencode dans le workspace)."
  }
}

# --- Les panneaux d'explication (D6 : pedagogie avant l'action) ----------------
function Explain-Pointer {
  Write-Host "  1) pointer : indiquez l'emplacement du bundle openkizuna sur CETTE machine."
  Write-Host "     L'emplacement est ecrit dans la config machine (gitignoree) du workspace."
}
function Explain-Chercher {
  Write-Host "  2) chercher : je cherche le marqueur .openkizuna.version dans les dossiers"
  Write-Host "     que vous indiquez (pas de scan de disque entier) et vous propose les candidats."
}
function Explain-Installer {
  Write-Host "  3) installer : git clone du repo declare dans la config partagee (assistant_git)"
  Write-Host "     a cote du workspace, puis definition de l'emplacement."
}
function Explain-Harness {
  Write-Host "  4) harness : met la couche IA (opencode) EN PLACE - binaire + .opencode/ + opencode.json."
  Write-Host "     Le bootstrap ne LA LANCE PAS : apres, demarrer 'opencode' dans le workspace."
  Write-Host "     (opencode est un harnais possible, declare dans la config - le slot est 'harness'.)"
}

# --- L'ecran (D7 : 1 ecran = en-tete + etat + actions) -------------------------
function Show-Screen {
  Write-Host ""
  Write-Host "================================================"
  Write-Host " OpenKizuna, votre auxiliaire de gestion de votre activite"
  Write-Host " bootstrap - etablit le lien avec le bundle (sans IA)"
  Write-Host "================================================"
  Write-Host " Si le bundle est deja sur cette machine : pointer (1) ou chercher (2)."
  Write-Host " Sinon : installer (3) - git clone de la config partagee."
  Show-State
  Write-Host ""
  Write-Host " Actions :"
  Write-Host "   1) pointer   - indiquer l'emplacement du bundle openkizuna"
  Write-Host "   2) chercher  - chercher le bundle sur le disque (dossiers a indiquer)"
  Write-Host "   3) installer - installer le bundle (git clone)"
  Write-Host "   4) harness   - le slot de la couche IA (opencode) : la mettre en place"
  Write-Host "   0) quitter   - quitter (rien n'est modifie)"
}

# --- Boucle (D7 : clear -> etat -> menu -> choix -> explication -> action
#     -> resultat -> retour ; apres chaque action, l'etat est RE-affiche) --------
function Run-Menu {
  while ($true) {
    if ($script:InputEof -or (Test-InputEof)) { break }   # stdin ferme : sortie propre, pas de boucle infinie
    Read-State                         # l'etat est relire depuis le disque a chaque ecran
    Clear-Screen
    Show-Screen
    Write-Host "  Votre choix (0-4) : " -NoNewline
    $ch = (Read-Line).Trim()
    # if/elseif (pas de switch) : un `break` dans un switch sortirait du switch,
    # pas de la boucle - le menu tournerait pour toujours apres `0`.
    if ($ch -eq "1") {
      Explain-Pointer
      $p = Read-Host "  Emplacement du bundle openkizuna ?"
      Act-Pointer $p
    }
    elseif ($ch -eq "2") {
      Explain-Chercher
      $s = Read-Host "  Dossiers a chercher ? (separes par espaces)"
      $ds = @($s -split '\s+' | Where-Object { $_ -ne "" })
      Act-Chercher $ds
    }
    elseif ($ch -eq "3") {
      Explain-Installer
      Act-Installer ""
    }
    elseif ($ch -eq "4") {
      Explain-Harness
      Act-Harness
    }
    elseif ($ch -eq "0") { Write-Host "Au revoir."; break }
    else { Write-Host "  Choix inconnu : $ch (attendu : 0-4)" }
    # retour menu : l'action (si confirmation) est suivie d'une pause, l'ecran est
    # re-claire et l'ETAT RE-AFFICHE en haut de boucle (le nouvel etat est visible).
    if ($ch -ne "0") {
      Write-Host ""
      Write-Host "  (revenir au menu : appuyer sur entree)" -NoNewline
      Read-Line | Out-Null
    }
  }
}

# --- Dispatch --------------------------------------------------------------------
$c = $args[0]
if ($null -eq $c) { Run-Menu; return }
$c = "$c" -replace '^[/-]', ''
switch ($c) {
  "pointer" { Act-Pointer $args[1] }
  "chercher" {
    $ds = @()
    if ($args.Count -ge 2) { $ds = @($args[1..($args.Count - 1)]) }
    Act-Chercher $ds
  }
  "installer" {
    $d = ""
    for ($i = 1; $i -lt $args.Count; $i++) {
      if ($args[$i] -eq "-dossier") { if ($i + 1 -lt $args.Count) { $d = $args[$i + 1]; $i++ } }
      elseif ($d -eq "") { $d = $args[$i] }
    }
    Act-Installer $d
  }
  "harness" { Act-Harness }
  "opencode" { Act-Harness }   # alias de compat (les anciens appels restent valides - pattern 11/12)
  "menu" { Run-Menu }
  "?" { Run-Menu }
  default { Write-Host "Action inconnue : $c (actions : pointer / chercher / installer / harness / menu)"; Run-Menu }
}
