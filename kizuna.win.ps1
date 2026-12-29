# kizuna.win.ps1 - openkizuna : ENTRY-POINT WINDOWS (natif, deterministe, sans IA, sans dependance)
# Nommage par famille d'OS (16/12, WP-0123) : le .win.ps1 = Windows ; P2 tranchee 16/12 :
# pas de renommage des .sh (le .sh est deja Unix) + signpost cross-OS (voir le garde en bas du header).
# L'ancien nom kizuna.ps1 reste fonctionnel = un shim qui delegue ici (zéro-breaking 16/12).
# Principe : tout ce qui est faisable sans IA se fait sans IA.
#   - l'IA (l'agent opencode) n'intervient QUE pour : conduire (mode B), ecouter (mode C), decider (add-ons).
#   - le reste (trouver les projets, classer, lire le frontmatter, deployer) est deterministe -> ici.
#   - une option REQUISE manquante -> une QUESTION, jamais un refus (WP-0106 : wizard par defaut).
#     ASSISTANT_NO_WIZARD=1 -> jamais de question (script/CI) ; ASSISTANT_WIZARD=oui -> toujours.
#
# ARCHITECTURE (WP-0025) : le projet est MINCE.
#   - la data = projet.md + le dossier kit (_openkizuna/ : l'etat + les phases 01..05) - elle voyage (sync chez un tiers).
#   - l'outillage = ce repo (le "bundle") : moteur, protocole, templates, checklists, harness opencode.
#   - la config de connexion = <dossier-kit>/registry/connexions.md (partagee, voyage) + connexions.local.md (machine).
#   - le bootstrap (bootstrap.ps1/.sh, dans le projet) retablit le bundle SANS IA : pointer/chercher/installer,
#     en annoncant + confirmant avant chaque action, puis propose le harness opencode.
#
# Usage : .\kizuna.win.ps1 <cmd> [args]  (macOS/Linux : ./kizuna.sh <cmd> [args])
#   scan               liste les projets des racines (assistes / pourraient / sans signal)
#   statut <projet>    phase + gate + avancement d'un projet (sans argument : le projet courant, ou la liste)
#   liste              les chantiers (nom + methode + phase + gate) - depuis le kit ou les racines (full : + le scan)
#   new <nom> [racine] cree un projet MINCE (data + config + lanceur mince + bootstrap)
#   add <dossier>      ajoute l'assistant (mince) a un projet existant (jamais d'ecrasement)
#   sync [--force-harness]  (depuis un projet) verifie le bundle (version) + le harness opencode (remplace update)
#   bootstrap          (depuis un projet) (re)installe le bundle : pointer / chercher / installer + harness
#   modules          les modules declares dans modules.json (fetch + merge des skills) - WP-0113/0114/0115
#   remark <texte>     (depuis un projet) journal des remarques au vol (remontee au projet assistant)
#   commence <nom>     -> l'agent : ouvre opencode dans le projet (handoff)
#   menu              le CADRAGE (beta-v1, WP-0128) : le projet cible + la prochaine action + les entrees fixes + les activites a cote
#   memoire           la memoire des habitudes apprises (niveaux instance + projet) - WP-0129
#   journal-watch       watcher du journal des echanges : ouvre l'editeur de note a chaque creation/modification (WP-0049)
#   ? / (aucun arg)    le menu (contextuel WP-0126 : dans un projet = les actions projet ; hors projet = toutes les commandes)
#
# Pure ASCII (Windows PowerShell 5.1 lit les .ps1 en ANSI sans BOM UTF-8).
# La logique de scan/statut vit ICI (source unique) : les commandes opencode /ap-scan-projets /ap-statut-projet l'appellent.

# Signpost cross-OS (P2' 16/12, WP-0123) : .win.ps1 sur non-Windows (pwsh) -> renvoi
# vers l'entry-point Unix (ce n'est pas l'OS de ce script, on indique le bon).
if ($PSVersionTable.PSVersion.Major -ge 6 -and -not $IsWindows) {
  Write-Host "Non-Windows detected: use the Unix entry point - kizuna.sh"
  exit 1
}
$ErrorActionPreference = "Stop"
# PSScriptRoot (et pas $MyInvocation.MyCommand.Path) : robuste quel que soit le mode d'appel
# (-File, & depuis un autre script, dot-sourcing). = le dossier qui contient ce script.
$Root = $PSScriptRoot
# Registre du kit lui-meme (inception) : le dossier kit = _openkizuna (12/12, WP-0112) ;
# le fallback _meta = le kit avant migration (zéro breaking pendant la passe).
$RegDir = Join-Path $Root "_openkizuna/registry"
if (-not (Test-Path $RegDir)) { $RegDir = Join-Path $Root "_meta/registry" }
$OldConn = Join-Path $RegDir "connexions.md"   # registre ANCIEN (fallback de transition)

# Config machine a la racine du kit (WP-0017) : 1er des 6 noms qui existe (3 nouveaux + 3 legacy 11/12).
$Config = $null
foreach ($cn in @(".openkizuna.config", "openkizuna.config", "openkizuna.config.md", ".assistant.config", "assistant.config", "assistant.config.md")) {
  if (Test-Path (Join-Path $Root $cn)) { $Config = Join-Path $Root $cn; break }
}

# Nom du dossier meta (defaut _openkizuna - 12/12, WP-0112) - lu de la config s'il existe.
function Get-MetaFolder {
  if ($null -ne $Config -and (Test-Path $Config)) {
    foreach ($l in (Get-Content $Config -Encoding UTF8)) {
      if ($l -match '^\s*meta_folder\s*=\s*(.+)$') {
        $v = $Matches[1].Trim()
        if ($v -ne "") { return $v }
      }
    }
  }
  return "_openkizuna"
}
$MetaFolder = Get-MetaFolder

# Version du rendu des surfaces (beta-v1, WP-0128 22/12 : le porteur compare les
# variantes du rendu pendant la beta - la prochaine = beta-v2).
$VERSION_MENU = "beta-v1"

# Les noms du dossier kit reconnus par lecture (WP-0112, 12/12 - compat zéro-breaking) :
# le NEUF = _openkizuna ; les anciens = _meta / _projet (les projets non migrés restent
# visibles dans scan/add/statut - la migration est faite WP-0112, pas le moteur qui juge).
function Get-MetaNames {
  $names = @()
  $cur = (Get-MetaFolder)
  if ($cur -ne "") { $names += $cur }
  foreach ($n in @("_openkizuna", "_meta", "_projet")) {
    if ($names -notcontains $n) { $names += $n }
  }
  return $names
}

# Source de verite d'un projet (WP-0019) : projet.md sinon <dossier-kit>/fiche.md
# (multi-noms WP-0112 : _openkizuna / _meta / _projet - les projets non migres restent lisibles).
function Get-ProjetSource([string]$p) {
  $pm = Join-Path $p "projet.md"
  if (Test-Path $pm) { return $pm }
  foreach ($mn in (Get-MetaNames)) {
    $f = Join-Path $p "$mn/fiche.md"
    if (Test-Path $f) { return $f }
  }
  return $pm
}

# Lit une ligne "key = value" de la config machine (vide si absente).
function Get-ConfigKey([string]$key) {
  if ($null -ne $Config -and (Test-Path $Config)) {
    foreach ($l in (Get-Content $Config -Encoding UTF8)) {
      if ($l -match '^\s*' + [regex]::Escape($key) + '\s*=\s*(.+)$') { return $Matches[1].Trim() }
    }
  }
  return ""
}

# -- Helpers -------------------------------------------------------------------
# Get-Racines : lit la ligne "racines = ..." de la config (ou fallback : registre ancien).
# Chaque entree : "<chemin> (<qualificatif>)", separees par " ; ". Le chemin ne contient pas de "(".
function Get-Racines {
  $line = $null
  if ($null -ne $Config -and (Test-Path $Config)) {
    foreach ($l in (Get-Content $Config -Encoding UTF8)) {
      if ($l -match '^\s*racines\s*=\s*(.+)$') { $line = $Matches[1].Trim(); break }
    }
  }
  if ($null -eq $line -and (Test-Path $OldConn)) {
    foreach ($l in (Get-Content $OldConn -Encoding UTF8)) {
      if ($l -match '^\s*- racines:\s*(.+)$') { $line = $Matches[1].Trim(); break }
    }
  }
  if ($null -eq $line -or $line -eq "aucune") { return @() }
  $paths = @([regex]::Matches($line, '(?:^|; )([^\(]+) \(') | ForEach-Object { $_.Groups[1].Value.Trim() } | Where-Object { $_ -ne "" })
  if ($paths.Count -eq 0) {
    # Tolerance (WP-0097) : ligne ecrite a la main sans qualificatif -> "a ; b"
    $paths = @($line -split '\s;\s' | ForEach-Object { $_.Trim().Trim('"') } | Where-Object { $_ -ne "" -and $_ -ne "aucune" })
  }
  return $paths
}

function Get-Signaux([string]$d) {
  $s = @()
  if (Test-Path (Join-Path $d ".git")) { $s += ".git" }
  foreach ($f in @("package.json","pyproject.toml","requirements.txt","pom.xml","build.gradle","go.mod","Cargo.toml","Dockerfile","README.md")) {
    if (Test-Path (Join-Path $d $f)) { $s += $f }
  }
  if (Test-Path (Join-Path $d "src")) { $s += "src/" }
  $mf = (Get-MetaFolder)
  if (Test-Path (Join-Path $d $mf)) { $s += "$mf/" }
  return $s
}

function Read-Frontmatter([string]$file) {
  $res = @{}
  if (-not (Test-Path $file)) { return $res }
  $txt = [System.IO.File]::ReadAllText($file, [System.Text.Encoding]::UTF8)
  if ($txt -match "(?m)^---[ \t]*\r?\n([\s\S]*?)\r?\n---") {
    foreach ($l in ($Matches[1] -split "`r?`n")) {
      if ($l -match '^([A-Za-z_][A-Za-z0-9_]*)[ \t]*:[ \t]*(.*)$') {
        $k = $Matches[1]; $v = $Matches[2].Trim()
        if ($v.Length -ge 2 -and (($v.StartsWith('"')) -or ($v.StartsWith("'")))) { $v = $v.Substring(1, $v.Length - 2) }
        $res[$k] = $v
      }
    }
  }
  return $res
}

# Lit la valeur d'une ligne "key: value" d'un fichier de config (ou vide si absente).
function Read-ConfLine([string]$file, [string]$key) {
  if (-not (Test-Path $file)) { return "" }
  foreach ($l in (Get-Content $file -Encoding UTF8)) {
    if ($l -match '^\s*' + [regex]::Escape($key) + '\s*:\s*(.+)$') { return $Matches[1].Trim() }
  }
  return ""
}

function Test-ProjectDir([string]$dir) {
  # Un projet = projet.md OU <dossier-kit>/fiche.md (multi-noms WP-0112 : _openkizuna/_meta/_projet).
  $hasP = Test-Path (Join-Path $dir "projet.md")
  if ($hasP) { return $true }
  foreach ($mf in (Get-MetaNames)) {
    if (Test-Path (Join-Path $dir "$mf/fiche.md")) { return $true }
  }
  return $false
}

function Find-Project([string]$name) {
  # Un projet = un dossier avec projet.md OU avec <meta>/fiche.md (projet sans code).
  $c = Join-Path $Root $name
  if (Test-ProjectDir $c) { return (Resolve-Path $c).Path }
  $c = Join-Path (Get-Location).Path $name
  if (Test-ProjectDir $c) { return (Resolve-Path $c).Path }
  foreach ($r in (Get-Racines)) {
    $c = Join-Path $r $name
    if (Test-ProjectDir $c) { return (Resolve-Path $c).Path }
  }
  return $null
}

# -- Wizard (WP-0106) : "ne rale pas, demande" ---------------------------------
# Regle : une option REQUISE manquante -> une QUESTION, jamais un refus.
# Ce qui ne se demande pas : les options a defaut evident (-doc, --force-harness, -statut).
# Aucune question quand personne ne peut repondre (stdin redirige / agent / CI / script) :
# on garde alors le message d'usage, non bloquant.
#   ASSISTANT_NO_WIZARD=1     -> jamais de question (mode deterministe)
#   ASSISTANT_WIZARD=oui      -> toujours (tests, demo, stdin redirige)
function Test-Wizard {
  $off = "$env:ASSISTANT_NO_WIZARD"; $on = "$env:ASSISTANT_WIZARD"
  if ($off -in @("1","oui","yes","true","on")) { return $false }
  if ($on -in @("1","oui","yes","true","on")) { return $true }
  try { if ([Console]::IsInputRedirected) { return $false } } catch { }
  return $true
}

# Question libre. Retourne le defaut si la reponse est vide ; $null si l'entree est fermee (EOF).
function Ask-Texte([string]$q, [string]$defaut = "") {
  $suf = ""
  if (-not [string]::IsNullOrWhiteSpace($defaut)) { $suf = "  [Entree = $defaut]" }
  $r = Read-Host ("  " + $q + $suf)
  if ($null -eq $r) { return $null }
  if ($r.Trim() -eq "") { return $defaut }
  return $r.Trim()
}

# Question dont la reponse est obligatoire (on redemande, sans reproche). "" si entree fermee.
function Ask-Obligatoire([string]$q) {
  while ($true) {
    $r = Ask-Texte $q
    if ($null -eq $r) { Write-Host "  Entree fermee : annule."; return "" }
    if ($r -ne "") { return $r }
    Write-Host "  (une valeur est necessaire pour continuer)"
  }
}

# Choix numerote. Retourne le NUMERO choisi (1..n) ou 0 = annuler.
function Ask-Choix([string]$q, [string[]]$choix, [int]$defaut = 1) {
  Write-Host ""
  Write-Host ("  " + $q)
  for ($i = 0; $i -lt $choix.Count; $i++) { Write-Host ("    {0}. {1}" -f ($i + 1), $choix[$i]) }
  # "0. annuler" seulement si la liste ne propose pas deja "annuler".
  $aZero = $true
  foreach ($o in $choix) { if ("$o" -match '^annul') { $aZero = $false } }
  if ($aZero) { Write-Host "    0. annuler" }
  while ($true) {
    $r = Ask-Texte "Choix" "$defaut"
    if ($null -eq $r) { return 0 }
    if ($r -match '^\d+$') {
      $n = [int]$r
      if ($n -ge 0 -and $n -le $choix.Count) { return $n }
    }
    Write-Host ("  Reponds par un numero de 1 a {0}, ou 0 pour annuler." -f $choix.Count)
  }
}

# Un dossier EXISTANT (cree sur demande). Retourne "" si annule.
function Ask-Dossier([string]$q, [string]$defaut = "") {
  while ($true) {
    $p = Ask-Texte $q $defaut
    if ($null -eq $p) { return "" }
    if ([string]::IsNullOrWhiteSpace($p)) { continue }
    if (Test-Path $p -PathType Container) { return (Resolve-Path $p).Path }
    $n = Ask-Choix ("Ce dossier n'existe pas : " + $p) @("le creer","saisir un autre chemin","annuler") 1
    if ($n -eq 1) {
      try { New-Item -ItemType Directory -Force -Path $p | Out-Null; return (Resolve-Path $p).Path }
      catch { Write-Host "  Creation impossible : $($_.Exception.Message)" }
    } elseif ($n -eq 0) { return "" }
  }
}

# Confirmation avant creation d'un chemin EXACT (annonce + confirmation, WP-0125 - pattern
# bootstrap de la decision 04/11). Retourne $true = continuer, $false = annuler.
# Mode non interactif (stdin redirige / ASSISTANT_NO_WIZARD) : pas de question - la
# destination est affichee et on continue (le mode machine ne doit jamais s'arreter sur
# une entree fermee). EOF a la question = annuler.
function Confirm-Creation([string]$target) {
  if (-not (Test-Wizard)) {
    Write-Host ("  Sera cree : {0}" -f $target)
    return $true
  }
  Write-Host ("  Le projet sera cree ici : {0}" -f $target)
  $n = Ask-Choix "Creer a cette adresse ?" @("oui","annuler") 1
  if ($n -eq 0) { return $false }
  return $true
}

# Les projets des racines (1 dossier avec projet.md ou <meta>/fiche.md = 1 projet).
function Get-Projets {
  $seen = @{}; $rows = @()
  foreach ($r in (Get-Racines)) {
    if (-not (Test-Path $r -PathType Container)) { continue }
    foreach ($d in (Get-ChildItem $r -Directory)) {
      if (-not (Test-ProjectDir $d.FullName)) { continue }
      $full = (Resolve-Path $d.FullName).Path
      if ($seen.ContainsKey($full)) { continue }
      $seen[$full] = $true
      $rows += [pscustomobject]@{ Nom = $d.Name; Chemin = $full }
    }
  }
  return $rows
}

# Choix d'un projet existant. Retourne l'objet projet (Nom + Chemin) ou $null.
function Ask-Projet([string]$q) {
  $projs = @(Get-Projets)
  if ($projs.Count -eq 0) { Write-Host "  Aucun projet dans les racines (voir : scan)."; return $null }
  $choix = @()
  foreach ($x in $projs) { $choix += ("{0}  [{1}]" -f $x.Nom, $x.Chemin) }
  $n = Ask-Choix $q $choix 1
  if ($n -eq 0) { return $null }
  return $projs[$n - 1]
}

# Depot MINCE du projet (WP-0025) : la data + la config de connexion + le lanceur mince + le bootstrap.
# L'outillage (protocole, templates, checklists, docs, tools, .opencode) NE PART PAS : il vit
# dans le bundle (ce repo), pointe par la config. $nom = nom du projet (pre-remplissage projet.md + fiche).
# Ne copie JAMAIS les donnees d'inception du kit (<dossier-kit>/fiche.md du kit, backlog/WP-*, logs/*, registry local).
# Jamais d'ecrasement : un fichier/dossier pre-existant est signale et ignore.
function Deploy-Kit([string]$target, [string]$nom) {
  $date = Get-Date -Format "yyyy-MM-dd"
  $utf8 = New-Object System.Text.UTF8Encoding($false)
  $copied = 0
  $skipped = @()

  # 1) projet.md : copie du template avec pre-remplissage (nom + date)
  #    WP-0127 : le template = tools/templates/projet.md (VIERGE, {{NOM}}/{{DATE}}).
  #    L'ancienne source (le projet.md DU KIT - la fiche du kit, remplie) produisait des
  #    projets COPIES byte-identiques du kit : le pre-remplissage ne touchait que les
  #    valeurs vides (key: ""), absentes d'une fiche remplie.
  $pmdSrc = Join-Path $Root "tools/templates/projet.md"
  if (Test-Path (Join-Path $target "projet.md")) {
    $skipped += "projet.md"
  } elseif (Test-Path $pmdSrc) {
    $pmd = [System.IO.File]::ReadAllText($pmdSrc, [System.Text.Encoding]::UTF8)
    $pmd = $pmd.Replace("{{NOM}}", $nom).Replace("{{DATE}}", $date)
    [System.IO.File]::WriteAllText((Join-Path $target "projet.md"), $pmd, $utf8)
    $copied += 1
  } else {
    $skipped += "projet.md (template absent : tools/templates/projet.md)"
  }

  # 2) Dossiers de phases (01..05) VIDES DANS LE DOSSIER KIT (WP-0112, 12/12) :
  #    un projet = projet.md + son contenu + UN seul dossier _openkizuna (l'etat + les artefacts).
  # Noms des phases = la methode PM2 FR du bundle (WP-0040 : methode/PM2/fr/).
  # (v2 : la methode du projet (frontmatter methode:) choisira l'arbo methode/<M>/<lang>/)
  $dirs = @(Get-ChildItem -Path (Join-Path $Root "methode/PM2/fr") -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -match '^0[0-9] ' } | ForEach-Object { $_.Name })
  foreach ($d in $dirs) {
    $t = Join-Path $target "$MetaFolder/$d"
    if (Test-Path $t) { $skipped += "$d/" }
    else {
      New-Item -ItemType Directory -Force -Path $t | Out-Null
      [System.IO.File]::WriteAllText((Join-Path $t ".gitkeep"), "", $utf8)
      $copied++
    }
  }

  # 3) dossier meta NEUF (pas celui du kit) + la config de connexion (partagee + machine)
  $proj = Join-Path $target $MetaFolder
  if (Test-Path $proj) {
    $skipped += "$MetaFolder/ (pre-existant, non touche)"
  } else {
    New-Item -ItemType Directory -Force -Path "$proj/backlog","$proj/logs","$proj/report","$proj/registry" | Out-Null
    # fiche.md depuis le template genere (tools/templates/fiche-projet.md)
    $fiche = [System.IO.File]::ReadAllText((Join-Path $Root "tools/templates/fiche-projet.md"), [System.Text.Encoding]::UTF8)
    $fiche = $fiche.Replace("{{NOM}}", $nom).Replace("{{DATE}}", $date)
    [System.IO.File]::WriteAllText((Join-Path $proj "fiche.md"), $fiche, $utf8)
    # docs de format (generiques, pas les donnees) - depuis le dossier meta du kit
    $bk = Join-Path $Root "$MetaFolder/backlog/README.md"
    if (Test-Path $bk) { Copy-Item $bk (Join-Path $proj "backlog/README.md") }
    $rg = Join-Path $Root "$MetaFolder/registry/README.md"
    if (Test-Path $rg) { Copy-Item $rg (Join-Path $proj "registry/README.md") }
    # config de connexion PARTAGEE (voyage avec le projet)
    $gitUrl = ""
    if (Get-Command git -ErrorAction SilentlyContinue) {
      try {
        $g = (& git -C $Root remote get-url origin 2>$null | Select-Object -First 1)
        if ($g) { $gitUrl = $g.Trim() }
      } catch { $gitUrl = "" }
    }
    $cl = @(
      "# registry/connexions.md - config de connexion PARTAGEE (voyage avec le projet - WP-0025)",
      "# assistant_git : le repo assistant (pour le bootstrap : installer)",
      "# assistant_ref : latest = la derniere version du bundle (ou <version> -> versions/<version>/)",
      "assistant_git: ${gitUrl}",
      "assistant_ref: latest",
      "meta_folder: ${MetaFolder}"
    )
    [System.IO.File]::WriteAllLines((Join-Path $proj "registry/connexions.md"), $cl, $utf8)
    # config de connexion MACHINE (gitignoree, ecrite par le bootstrap - pre-remplie : le bundle est sur CETTE machine)
    # Chemin en C:/... (barres obliques) : lisible par le lanceur PS, le lanceur bash (MSYS) et opencode.
    $cll = @(
      "# registry/connexions.local.md - config de connexion MACHINE (gitignoree, ecrite par le bootstrap)",
      "assistant_local: $($Root -replace '\\','/')"
    )
    [System.IO.File]::WriteAllLines((Join-Path $proj "registry/connexions.local.md"), $cll, $utf8)
    [System.IO.File]::WriteAllText((Join-Path $proj "logs/.gitkeep"), "", $utf8)
    [System.IO.File]::WriteAllText((Join-Path $proj "report/.gitkeep"), "", $utf8)
    $copied += 1
  }

  # 4) .gitignore (template projet : gitignore la partie machine de la config + le harness)
  $giSrc = Join-Path $Root "tools/templates/gitignore-projet.md"
  if (Test-Path (Join-Path $target ".gitignore")) { $skipped += ".gitignore" }
  else { Copy-Item $giSrc (Join-Path $target ".gitignore"); $copied++ }

  # 5) Lanceur mince + bootstrap (les 2 : PS + bash, un par OS). Le lanceur Windows du
  #    PROJET garde le nom court kizuna.ps1 (WP-0123 P1 : seulement les entry-points du
  #    CORE sont .win.ps1 ; le nom du lanceur projet = tranché avec WP-0117, entrée okiz).
  $map = @{ "kizuna.ps1" = "lanceur-openkizuna.ps1"; "kizuna.sh" = "lanceur-openkizuna.sh"; "bootstrap.ps1" = "bootstrap-openkizuna.ps1"; "bootstrap.sh" = "bootstrap-openkizuna.sh" }
  foreach ($dst in @("kizuna.ps1","kizuna.sh","bootstrap.ps1","bootstrap.sh")) {
    $s = Join-Path $Root ("tools/templates/" + $map[$dst])
    if (Test-Path (Join-Path $target $dst)) { $skipped += $dst }
    else { Copy-Item $s (Join-Path $target $dst); $copied++ }
  }

  # 6) opencode.json : le harness pointe le protocole DANS LE BUNDLE (chemin absolu, en /)
  $ocJson = Join-Path $target "opencode.json"
  if (Test-Path $ocJson) { $skipped += "opencode.json" }
  else {
    $bs = $Root -replace '\\','/'
    # Les 2 lignes a concat se pre-computent en etats 1-ligne : sur cette machine, le parser PS
    # casse un "+" a l'interieur d'un array multi-elements (regression, test 19/11) -> JSON invalide.
    $li = '  "instructions": ["' + $bs + '/AGENT-projet.md", "projet.md"],'
    $ls = '  "skills": ["' + $bs + '/.opencode/skills"]'
    $jl = @('{',
      '  "$schema": "https://opencode.ai/config.json",',
      '  "default_agent": "openkizuna-projet",',
      $li,
      $ls,
      '}')
    [System.IO.File]::WriteAllText($ocJson, (($jl -join "`n") + "`n"), $utf8)
    $copied += 1
  }

  return @{ Copied = $copied; Skipped = $skipped }
}

# Deploie le harness opencode du projet depuis le bundle (zero ecrasement : seuls les
# fichiers ABSENTS du projet sont copies ; opencode.json cree si absent, JAMAIS ecrase ;
# .gitignore complete en append). Retourne la liste des chemins ajoutes (relatifs au projet).
function Deploy-Harness([string]$target, [string]$bundle, [string]$meta) {
  $utf8 = New-Object System.Text.UTF8Encoding($false)
  $added = @()
  # 1) .opencode/agent + command (fichiers manquants, recursif) - les SKILLS ne se copient PAS :
  #    l'opencode.json du projet les pointe dans le bundle (champ "skills", toujours frais)
  foreach ($sub in @("agent","command")) {
    $src = Join-Path $bundle ".opencode/$sub"
    if (-not (Test-Path $src)) { continue }
    $dst = Join-Path $target ".opencode/$sub"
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
  # 2) opencode.json (cree si absent - JAMAIS ecrase : il pointe le bundle de CETTE machine)
  $ocJson = Join-Path $target "opencode.json"
  if (-not (Test-Path $ocJson)) {
    $bs = $bundle -replace '\\','/'
    # Idem Deploy-Kit : concat en etats 1-ligne (le parser PS casse le "+" dans les arrays).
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
  # 3) .gitignore : les lignes machine (append, jamais d'ecrasement)
  $gi = Join-Path $target ".gitignore"
  if (-not (Test-Path $gi)) {
    $gf = Join-Path $bundle "tools/templates/gitignore-projet.md"
    if (Test-Path $gf) { Copy-Item $gf $gi; $added += ".gitignore" }
  } else {
    $c = [System.IO.File]::ReadAllText($gi, [System.Text.Encoding]::UTF8)
    $addl = @()
    if ($c -notmatch '(?m)^[ \t]*\.opencode/') { $addl += ".opencode/" }
    if ($c -notmatch ('(?m)^[ \t]*' + [regex]::Escape("$meta/registry/connexions.local.md"))) { $addl += "$meta/registry/connexions.local.md" }
    if ($addl.Count -gt 0) {
      [System.IO.File]::WriteAllText($gi, ($c.TrimEnd("`r","`n") + "`r`n" + ($addl -join "`r`n") + "`r`n"), $utf8)
      $added += ".gitignore (append)"
    }
  }
  return $added
}

# -- Remarque au vol (WP-0021) -------------------------------------------------
# Journal des remarques : on note au fil de l'usage, on remonte au projet assistant.
function Cmd-Remarque([string]$msg) {
  $wiz = Test-Wizard
  $p = (Get-Location).Path
  if (-not (Test-ProjectDir $p)) {
    if (-not $wiz) { Write-Host "Tu n'es pas dans un projet (relancer depuis le dossier d'un projet - avec projet.md ou $MetaFolder/)."; return }
    $x = Ask-Projet "Tu n'es pas dans un projet : noter la remarque dans quel projet ?"
    if ($null -eq $x) { Write-Host "  Annule : rien n'a ete note."; return }
    $p = $x.Chemin
  }
  if ([string]::IsNullOrWhiteSpace($msg)) {
    if (-not $wiz) { Write-Host "Usage : kizuna remark <ta remarque>"; return }
    Write-Host "  Ta remarque (une ligne vide pour terminer) :"
    $lignes = @()
    while ($true) {
      $l = Read-Host "  >"
      if ($null -eq $l -or $l.Trim() -eq "") { break }
      $lignes += $l.Trim()
    }
    if ($lignes.Count -eq 0) { Write-Host "  Annule : rien n'a ete note."; return }
    $msg = ($lignes -join " ")
  }
  $dir = Join-Path $p "$MetaFolder/registry"
  if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
  $f = Join-Path $dir "remarques.md"
  $date = Get-Date -Format "yyyy-MM-dd"
  $utf8 = New-Object System.Text.UTF8Encoding($false)
  $line = "- [$date] $msg"
  if (Test-Path $f) {
    $c = [System.IO.File]::ReadAllText($f, [System.Text.Encoding]::UTF8)
    [System.IO.File]::WriteAllText($f, ($c + $line + "`r`n"), $utf8)
  } else {
    $h = "# remarques.md - journal des remarques au vol`r`n> Notes pendant l'usage (kit ou projet) ; l'agent propose de remonter au projet assistant les entrees marqees [pour l'assistant].`r`n"
    [System.IO.File]::WriteAllText($f, ($h + $line + "`r`n"), $utf8)
  }
  Write-Host "Notee : $f"
  Write-Host "  Pour une amelioration du kit : ajouter [pour l'assistant] dans l'entree."
}

# -- Commandes -----------------------------------------------------------------
# sync (WP-0025 - remplace update) : le projet est MINCE - il n'y a plus de copie locale
# de l'outillage a resynchroniser. sync verifie :
#   1) le bundle (reference assistant_ref + version trouvee + arriere local git, best effort)
#   2) la presence du lanceur mince + du bootstrap (ajout des absents seulement)
#   3) le harness opencode : ajoute les fichiers manquants (zero ecrasement ;
#      --force-harness pour regenerer le harness depuis le bundle)
function Cmd-Sync([bool]$forceHarness) {
  $p = (Get-Location).Path
  if (-not (Test-ProjectDir $p)) {
    Write-Host "Tu n'es pas dans un projet (relancer depuis le dossier d'un projet - avec projet.md ou $MetaFolder/)."
    return
  }
  # Config de connexion du projet (partagee + machine) - meme logique que le lanceur mince.
  # Multi-noms (WP-0112) : le 1er registry existant gagne (_openkizuna / _meta / _projet).
  $shared = ""; $localf = ""; $meta = $MetaFolder
  foreach ($mn in (Get-MetaNames)) {
    $c = Join-Path $p "$mn/registry/connexions.md"
    if (Test-Path $c) { $shared = $c; $localf = Join-Path $p "$mn/registry/connexions.local.md"; $meta = $mn; break }
  }
  if ($shared -eq "") { $shared = Join-Path $p "$MetaFolder/registry/connexions.md"; $localf = Join-Path $p "$MetaFolder/registry/connexions.local.md" }
  $mfCfg = Read-ConfLine $shared "meta_folder"
  if ($mfCfg -ne "") {
    $meta = $mfCfg
    $shared = Join-Path $p "$meta/registry/connexions.md"
    $localf = Join-Path $p "$meta/registry/connexions.local.md"
  }
  $ref = Read-ConfLine $shared "assistant_ref"
  if ($ref -eq "") { $ref = "latest" }
  $b = Read-ConfLine $localf "assistant_local"
  if ($ref -ne "latest" -and (Test-Path (Join-Path $b "versions"))) { $b = Join-Path $b "versions/$ref" }
  # Bundle valide : moteur (nouveau ou ancien nom) + marqueur version (nouveau ou ancien) - zero breaking (11/12).
  $bEngine = (Test-Path (Join-Path $b "kizuna.win.ps1")) -or (Test-Path (Join-Path $b "kizuna.ps1")) -or (Test-Path (Join-Path $b "assistant.ps1"))
  $bMarker = (Test-Path (Join-Path $b ".openkizuna.version")) -or (Test-Path (Join-Path $b ".assistant.version"))
  $bValid = ($b -ne "") -and $bEngine -and $bMarker
  if (-not $bValid) {
    Write-Host ""
    Write-Host "Pas de bundle valide sur cette machine (assistant_local : $(if ($b -eq '') { '(non defini)' } else { $b }))."
    Write-Host "  -> lancer le bootstrap :  .\bootstrap.ps1   (pointer / chercher / installer)"
    return
  }
  Write-Host ""
  Write-Host "sync - projet : $p"
  Write-Host "  Bundle  : $b"
  if (Test-Path (Join-Path $b ".openkizuna.version")) { $ver = (Get-Content (Join-Path $b ".openkizuna.version") -TotalCount 1).Trim() }
  else { $ver = (Get-Content (Join-Path $b ".assistant.version") -TotalCount 1).Trim() }
  Write-Host ("  Version : {0}   (reference : {1})" -f $ver, $ref)
  # Si le bundle est un repo git local : arriere local vs upstream (sans reseau, best effort).
  if (Test-Path (Join-Path $b ".git")) {
    try {
      $behind = (& git -C $b rev-list --count "HEAD..@{u}" 2>$null | Select-Object -First 1).Trim()
      if ($behind -match '^\d+$' -and [int]$behind -gt 0) {
        Write-Host ("  NB : le bundle est {0} commit(s) arriere de son upstream local (git pull possible - c'est a toi de le faire)." -f $behind)
      }
    } catch { }
  }
  # 2) Presence du lanceur mince + du bootstrap (ajout des absents seulement).
  #    Noms du lanceur du PROJET non changés (WP-0123 P1 = core seul ; le nom du lanceur
  #    projet est tranché avec WP-0117).
  $map = @{ "kizuna.ps1" = "lanceur-openkizuna.ps1"; "kizuna.sh" = "lanceur-openkizuna.sh"; "bootstrap.ps1" = "bootstrap-openkizuna.ps1"; "bootstrap.sh" = "bootstrap-openkizuna.sh" }
  $addedFiles = @()
  foreach ($dst in @("kizuna.ps1","kizuna.sh","bootstrap.ps1","bootstrap.sh")) {
    $s = Join-Path $b ("tools/templates/" + $map[$dst])
    if ((Test-Path $s) -and -not (Test-Path (Join-Path $p $dst))) { Copy-Item $s (Join-Path $p $dst); $addedFiles += $dst }
  }
  if ($addedFiles.Count -gt 0) { Write-Host ("  Lanceur : ajoutes (absents) - {0}" -f ($addedFiles -join ", ")) }
  # 3) Le harness opencode
  $ocAgent = Join-Path $p ".opencode/agent/openkizuna-projet.md"
  $ocJson = Join-Path $p "opencode.json"
  $need = (-not (Test-Path $ocAgent)) -or (-not (Test-Path $ocJson))
  if ($forceHarness) {
    Write-Host "  Harness : --force-harness -> regeneration depuis le bundle (remplace .opencode/agent+command + opencode.json, skills pointees)."
    $a = Read-Host "  Confirmer ? (o/n)"
    if ($a -eq "o" -or $a -eq "oui" -or $a -eq "yes" -or $a -eq "y") {
      foreach ($sub in @("agent","command")) { $d = Join-Path $p ".opencode/$sub"; if (Test-Path $d) { Remove-Item $d -Recurse -Force } }
      if (Test-Path $ocJson) { Remove-Item $ocJson -Force }
      $added = @(Deploy-Harness -Target $p -Bundle $b -Meta $meta)
      foreach ($x in $added) { Write-Host ("    + {0}" -f $x) }
    } else { Write-Host "  Annule." }
  } elseif ($need) {
    Write-Host "  Harness : incomplet/absent (a ajouter, zero ecrasement) :"
    if (-not (Test-Path $ocAgent)) { Write-Host "    + .opencode/agent/ + .opencode/command/  (copies du bundle)" }
    if (-not (Test-Path $ocJson)) { Write-Host "    + opencode.json  (instructions -> AGENT-projet.md du bundle + skills -> .opencode/skills du bundle + projet.md)" }
    Write-Host "    + .gitignore  (lignes machine, en append)"
    $a = Read-Host "  Deployer ? (o/n)"
    if ($a -eq "o" -or $a -eq "oui" -or $a -eq "yes" -or $a -eq "y") {
      $added = @(Deploy-Harness -Target $p -Bundle $b -Meta $meta)
      foreach ($x in $added) { Write-Host ("    + {0}" -f $x) }
    } else { Write-Host "  Passe - a refaire :  kizuna sync" }
  } else {
    Write-Host "  Harness : deploye."
  }
  Write-Host ""
  Write-Host "  sync OK."
  if ($ref -eq "latest") { Write-Host "  (Pour figer une version : assistant_ref: <version> dans $shared - le projet migre quand il le sent.)" }
}

# bootstrap (WP-0025) : lance le bootstrap DU PROJET (retablit le bundle sans IA :
# pointer / chercher / installer + le harness opencode). Delegue aux args.
function Cmd-Bootstrap([string[]]$extra) {
  $p = (Get-Location).Path
  if (-not (Test-ProjectDir $p)) {
    Write-Host "Tu n'es pas dans un projet (relancer depuis le dossier d'un projet)."
    return
  }
  $boot = Join-Path $p "bootstrap.ps1"
  if (-not (Test-Path $boot)) {
    Write-Host "bootstrap.ps1 absent dans $p (projet incomplet - relancer l'add sur ce dossier)."
    return
  }
  & $boot @extra
}
function Cmd-Scan {
  $roots = @(Get-Racines)
  if ($roots.Count -eq 0) {
    Write-Host "Aucune racine definie."
    Write-Host "  -> relancer l'install (install.win.ps1) pour definir les racines, puis relancer le scan."
    return
  }
  $wiz = Test-Wizard
  $t_kit = 0; $t_part = 0; $t_pour = 0; $t_plain = 0
  $candNum = 0; $candChemin = @()
  foreach ($r in $roots) {
    Write-Host ""
    Write-Host "=== $r ==="
    if (-not (Test-Path $r)) { Write-Host "  (racine absente)"; continue }
    $dirs = @(Get-ChildItem -Path $r -Directory -Force -ErrorAction SilentlyContinue | Where-Object { $_.Name -notlike '.*' })
    if ($dirs.Count -eq 0) { Write-Host "  (vide)"; continue }
    $mince = @(); $legacy = @(); $parts = @(); $pourrs = @(); $plain = @()
    $mfScan = (Get-MetaFolder)
    $mfNames = @(Get-MetaNames)
    foreach ($d in $dirs) {
      $hasP = Test-Path (Join-Path $d.FullName "projet.md")
      $hasA = Test-Path (Join-Path $d.FullName "AGENT-projet.md")
      $hasM = $false
      foreach ($mn in $mfNames) { if (Test-Path (Join-Path $d.FullName $mn)) { $hasM = $true; break } }
      if ($hasP -and $hasM) {
        # Assiste (WP-0025) : la data (projet.md) + la couche meta.
        # "mince" = l'outillage est dans le bundle ; "copie complete" = legacy (l'outillage est copie dans le projet).
        if ($hasA) { $legacy += $d } else { $mince += $d }
      }
      elseif ($hasP -or $hasA -or $hasM) { $parts += $d }
      else {
        $s = @(Get-Signaux $d.FullName)
        if ($s.Count -gt 0) { $pourrs += [pscustomobject]@{ Dir = $d; Sig = $s } }
        else { $plain += $d }
      }
    }
    # Affichage en tableau (12/12) : en-tete + ligne de separation + colonnes alignees ;
    # la derniere colonne est de largeur variable -> la ligne de separation est calculee
    # sur le max du contenu (lignes pre-constituees) ; nom tronque pour garder l'alignement
    # (aucun caractere non ASCII - PS 5.1 ANSI).
    if (($mince.Count + $legacy.Count) -gt 0) {
      Write-Host "  [Assistes]"
      $rows = @()
      foreach ($d in $mince) {
        $fm = Read-Frontmatter (Join-Path $d.FullName "projet.md")
        $nm = $d.Name; if ($nm.Length -gt 38) { $nm = $nm.Substring(0, 38) }
        $mt = $fm["methode"]; if ($mt -eq "") { $mt = "methode non declaree" }
        $rows += ,@($nm, $mt, $fm["phase"], $fm["gate_suivant"], "mince")
      }
      foreach ($d in $legacy) {
        $fm = Read-Frontmatter (Join-Path $d.FullName "projet.md")
        $nm = $d.Name; if ($nm.Length -gt 38) { $nm = $nm.Substring(0, 38) }
        $mt = $fm["methode"]; if ($mt -eq "") { $mt = "methode non declaree" }
        $rows += ,@($nm, $mt, $fm["phase"], $fm["gate_suivant"], "copie complete, pre-WP-0025")
      }
      $w5 = "statut".Length
      foreach ($x in $rows) { if ($x[4].Length -gt $w5) { $w5 = $x[4].Length } }
      Write-Host ("    {0,-38} {1,-20} {2,-14} {3,-8} {4}" -f "nom", "methode", "phase", "gate", "statut")
      Write-Host ("    {0} {1} {2} {3} {4}" -f ("-" * 38), ("-" * 20), ("-" * 14), ("-" * 8), ("-" * $w5))
      foreach ($x in $rows) {
        Write-Host ("    {0,-38} {1,-20} {2,-14} {3,-8} {4}" -f $x[0], $x[1], $x[2], $x[3], $x[4])
      }
    }
    if ($parts.Count -gt 0) {
      Write-Host "  [A completer]  (le numero sert a :  kizuna add <n>)"
      $rows = @()
      foreach ($d in $parts) {
        $candNum++
        $candChemin += $d.FullName
        $hasP = Test-Path (Join-Path $d.FullName "projet.md")
        $hasA = Test-Path (Join-Path $d.FullName "AGENT-projet.md")
        $hasM = Test-Path (Join-Path $d.FullName $mfScan)
        $detail = "partiel (projet.md + $mfScan/ attendus)"
        if ($hasM -and -not $hasP) { $detail = "projet sans code (ne contient que $mfScan) -> kizuna add" }
        elseif ($hasP -and -not $hasM) { $detail = "manque $mfScan/ -> kizuna add" }
        elseif ($hasA -and -not $hasP) { $detail = "copie du kit sans projet.md -> kizuna add" }
        $nm = $d.Name; if ($nm.Length -gt 34) { $nm = $nm.Substring(0, 33) + "..." }
        $rows += ,@([string]$candNum, $nm, $detail)
      }
      $w3 = "detail".Length
      foreach ($x in $rows) { if ($x[2].Length -gt $w3) { $w3 = $x[2].Length } }
      Write-Host ("    {0,-4} {1,-34} {2}" -f "n", "nom", "detail")
      Write-Host ("    {0} {1} {2}" -f ("-" * 4), ("-" * 34), ("-" * $w3))
      foreach ($x in $rows) {
        Write-Host ("    {0,-4} {1,-34} {2}" -f $x[0], $x[1], $x[2])
      }
    }
    if ($pourrs.Count -gt 0) {
      Write-Host "  [Pourraient (signaux)]  (le numero sert a :  kizuna add <n>)"
      $rows = @()
      foreach ($p in $pourrs) {
        $candNum++
        $candChemin += $p.Dir.FullName
        $s = $p.Sig
        if ($s.Count -gt 4) { $s = $s[0..3] + "..." }
        $nm = $p.Dir.Name; if ($nm.Length -gt 34) { $nm = $nm.Substring(0, 33) + "..." }
        $rows += ,@([string]$candNum, $nm, ($s -join ", "))
      }
      $w3 = "signaux".Length
      foreach ($x in $rows) { if ($x[2].Length -gt $w3) { $w3 = $x[2].Length } }
      Write-Host ("    {0,-4} {1,-34} {2}" -f "n", "nom", "signaux")
      Write-Host ("    {0} {1} {2}" -f ("-" * 4), ("-" * 34), ("-" * $w3))
      foreach ($x in $rows) {
        Write-Host ("    {0,-4} {1,-34} {2}" -f $x[0], $x[1], $x[2])
      }
    }
    if ($plain.Count -gt 0) {
      Write-Host "  [Sans signal]  (le numero sert a :  kizuna add <n>)"
      $rows = @()
      foreach ($d in $plain) {
        $candNum++
        $candChemin += $d.FullName
        $nm = $d.Name; if ($nm.Length -gt 34) { $nm = $nm.Substring(0, 33) + "..." }
        $rows += ,@([string]$candNum, $nm)
      }
      Write-Host ("    {0,-4} {1}" -f "n", "nom")
      Write-Host ("    {0} {1}" -f ("-" * 4), ("-" * 34))
      foreach ($x in $rows) {
        Write-Host ("    {0,-4} {1}" -f $x[0], $x[1])
      }
    }
    $t_kit += ($mince.Count + $legacy.Count); $t_part += $parts.Count; $t_pour += $pourrs.Count; $t_plain += $plain.Count
    Write-Host ("  -> {0} dossiers : {1} assistes, {2} a completer, {3} pourraient, {4} sans signal" -f $dirs.Count, ($mince.Count + $legacy.Count), $parts.Count, $pourrs.Count, $plain.Count)
  }
  Write-Host ""
  Write-Host ("Total : {0} dossiers - {1} assistes, {2} a completer, {3} pourraient, {4} sans signal" -f ($t_kit + $t_part + $t_pour + $t_plain), $t_kit, $t_part, $t_pour, $t_plain)
  Write-Host "Travailler sur un projet :  kizuna commence <nom>   (ou, dans opencode : 'commence le projet <nom>')"
  Write-Host "Ajouter l'assistant (mince) a un dossier :  kizuna add <dossier>   (ou  add <n> = le numero d'un candidat ci-dessus)   (jamais d'ecrasement)"
  if ($wiz -and $candChemin.Count -gt 0) {
    $r = Ask-Texte "Placer l'assistant sur un numero de candidat ? (vide = ne rien faire)" ""
    if ($null -ne $r -and $r.Trim() -ne "") {
      $sel = @($r.Trim() -split '\s+' | Where-Object { $_ -ne "" })
      $ok = $true
      foreach ($t in $sel) {
        if ($t -notmatch '^\d+$' -or [int]$t -lt 1 -or [int]$t -gt $candNum) { $ok = $false; Write-Host ("  '{0}' : numero inconnu (1..{1})" -f $t, $candNum); continue }
      }
      if (-not $ok) { return }
      foreach ($t in $sel) {
        $i = [int]$t - 1
        Cmd-Add $candChemin[$i]
      }
    }
  }
}

# Show-ProjetListe : la liste des chantiers (methode + nom + phase + gate) - WP-0024 + N-040.
# La methode primaire s'affiche AVANT le statut (decision 08/12) : frontmatter methode: ;
# le fallback est explicite ("methode non declaree"), jamais un vide [ / ].
# Argument $full (N-040) : liste + le scan complet (les candidats y portent un numero = kizuna add <n>).
function Show-ProjetListe([bool]$full = $false) {
  $rows = @()
  foreach ($d in @(Get-Projets)) {
    $src = Get-ProjetSource $d.Chemin
    $fm = Read-Frontmatter $src
    $meth = $fm["methode"]
    if ($meth -eq "") { $meth = "methode non declaree" }
    $rows += [pscustomobject]@{ Nom = $d.Nom; Methode = $meth; Phase = $fm["phase"]; Gate = $fm["gate_suivant"] }
  }
  Write-Host ""
  if ($rows.Count -eq 0) { Write-Host "Aucun chantier trouve dans les racines."; return }
  Write-Host ("  Chantiers ({0}) :  statut <nom>  (le nom = le nom du dossier)" -f $rows.Count)
  foreach ($x in $rows) {
    Write-Host ("    {0,-28} {1,-14} [{2,-14} / {3}]" -f $x.Nom, $x.Methode, $x.Phase, $x.Gate)
  }
  if ($full) {
    Write-Host ""
    Write-Host "  Les dossiers SANS l'assistant (le numero sert a :  kizuna add <n>) :"
    Cmd-Scan
  } else {
    Write-Host "  (les dossiers SANS l'assistant (candidats a installer) :  scan   -  ou :  liste full)"
  }
}

function Cmd-Statut([string]$name) {
  # Sans argument : le projet du DOSSIER COURANT (si c'en est un) - pour le /ap-statut-projet depuis le projet.
  # Hors projet : la liste des projets (WP-0024), puis on demande lequel (WP-0106).
  $wiz = Test-Wizard
  if ([string]::IsNullOrWhiteSpace($name)) {
    if (Test-ProjectDir (Get-Location).Path) { $p = (Get-Location).Path }
    else {
      Show-ProjetListe
      if (-not $wiz) { return }
      $x = Ask-Projet "Voir le detail de quel projet ?"
      if ($null -eq $x) { return }
      $p = $x.Chemin
    }
  } else {
    $p = Find-Project $name
    if ($null -eq $p) {
      if (-not $wiz) {
        Write-Host "Projet '$name' introuvable (cherche dans le kit, le dossier courant et les racines)."
        Show-ProjetListe
        return
      }
      Show-ProjetListe
      Write-Host "  Projet '$name' introuvable (cherche dans le kit, le dossier courant et les racines)."
      $x = Ask-Projet "Voir le detail de quel projet ?"
      if ($null -eq $x) { return }
      $p = $x.Chemin
    }
  }
  # Source de verite : projet.md sinon <dossier-kit>/fiche.md (projet sans code - WP-0019,
  # multi-noms WP-0112).
  $srcFile = Get-ProjetSource $p
  $srcLabel = (Split-Path $srcFile -Leaf)
  if ($srcLabel -eq "fiche.md") { $srcLabel = (Split-Path (Split-Path $srcFile -Parent) -Leaf) + "/fiche.md" }
  $fm = Read-Frontmatter $srcFile
  Write-Host ""
  Write-Host "=== Statut : $(Split-Path $p -Leaf) ==="
  Write-Host "  (source : $srcLabel)"
  Write-Host ("  Phase : {0}   |   Gate suivant : {1}" -f $fm["phase"], $fm["gate_suivant"])
  # Pedagogie (WP-0022) : phases sautees = signalees (la table d'avancement = source de verite).
  $in3 = $false; $table = $false
  $phaseNames = @(); $gateByPhase = @{}
  $lines3 = [System.IO.File]::ReadAllLines($srcFile, [System.Text.Encoding]::UTF8)
  foreach ($l in $lines3) {
    if ($l -match '^## 3\.') { $in3 = $true; continue }
    if ($in3 -and $l -match '^## ') { break }
    if ($in3 -and $l.TrimStart().StartsWith("|")) {
      if (-not $table -and $l -match '^\| Phase \|') { $table = $true; Write-Host "  Avancement :" }
      if ($table) { Write-Host ("    {0}" -f $l.Trim()) }
      $cells = @(($l -split '\|') | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne "" })
      if ($cells.Count -ge 4 -and $cells[0] -ne "Phase" -and $cells[0] -notmatch '^-+$') {
        $nm = ($cells[0] -replace '\*','').Trim()
        $phaseNames += $nm
        $gateByPhase[$nm] = $cells[3]
      }
    }
  }
  # Phase courante -> rang (prefixe ASCII : les noms reels peuvent etre accentues).
  $cp = "Lan"
  if ($fm["phase"] -like "Pla*") { $cp = "Pla" } elseif ($fm["phase"] -like "Ex*") { $cp = "Ex" } elseif ($fm["phase"] -like "Cl*") { $cp = "Cl" }
  $idx = -1
  for ($i = 0; $i -lt $phaseNames.Count; $i++) { if ($phaseNames[$i] -like "$cp*") { $idx = $i; break } }
  $ok1 = [string][char]0x2611   # case a cocher cochee (gate vert)
  $ok2 = [string][char]0x2705   # marque de verification
  $dash = [string][char]0x2014  # tiret long (pas de gate sur cette phase)
  if ($idx -ge 1) {
    $saut = @()
    for ($i = 0; $i -lt $idx; $i++) {
      $g = "$($gateByPhase[$phaseNames[$i]])"
      if ($g.StartsWith($dash)) { continue }
      if (-not ($g.Contains($ok1) -or $g.Contains($ok2))) { $saut += $phaseNames[$i] }
    }
    if ($saut.Count -gt 0) { Write-Host ("  Sautees : {0}   (gate non vert - a combler par maitrise, pas par dehabitude)" -f ($saut -join ", ")) }
  }
  # Roles + tickets (alignement avec la version bash - promis par le doc de la commande).
  $roles = ""
  if ($fm["sponsor"] -ne "") { $roles = "sponsor: $($fm['sponsor'])" }
  if ($fm["bm"] -ne "") { $roles += $(if ($roles) { "  |  " } else { "" }) + "bm: $($fm['bm'])" }
  if ($fm["cp"] -ne "") { $roles += $(if ($roles) { "  |  " } else { "" }) + "cp: $($fm['cp'])" }
  if ($fm["moe"] -ne "") { $roles += $(if ($roles) { "  |  " } else { "" }) + "moe: $($fm['moe'])" }
  if ($roles -ne "") { Write-Host ("  Roles   : {0}" -f $roles) } else { Write-Host "  Roles   : (non identifies)" }
  $tix = ""
  if ($fm["sp_project"] -ne "") { $tix = "SP: $($fm['sp_project'])" }
  if ($fm["op_id"] -ne "") { $tix += $(if ($tix) { "  |  " } else { "" }) + "OP: $($fm['op_id'])" }
  if ($tix -ne "") { Write-Host ("  Tickets : {0}" -f $tix) } else { Write-Host "  Tickets : (aucune connexion active)" }
}

function Cmd-New([string]$name, [string]$rootOverride, [bool]$doc) {
  # NB : pas de $root ici - PowerShell est insensible a la casse, $root ecraserait le $Root global (chemin du kit).
  $wiz = Test-Wizard
  # Nom (requis) : question si manquant.
  if ([string]::IsNullOrWhiteSpace($name)) {
    if (-not $wiz) { Write-Host "Usage : kizuna new <nom> [racine] [-doc]"; return }
    Write-Host ""
    Write-Host "  Creation d'un projet MINCE : la doc + la config de connexion + le lanceur (l'outillage reste dans le bundle)."
    $name = Ask-Obligatoire "Nom du projet"
    if ($name -eq "") { Write-Host "  Annule : rien n'a ete cree."; return }
  }
  while ($name -match '[<>:"/\\|?*]') {
    if (-not $wiz) { Write-Host "Nom invalide : $name (caracteres interdits : < > : / \ | ? *)"; return }
    Write-Host "  Ce nom ne peut pas etre un dossier (< > : / \ | ? * sont interdits)."
    $name = Ask-Obligatoire "Nom du projet"
  }
  $rroot = $rootOverride
  if ([string]::IsNullOrWhiteSpace($rroot)) {
    $roots = @(Get-Racines)
    if (-not $wiz) {
      if ($roots.Count -eq 0) { Write-Host "Aucune racine definie : passe une racine (kizuna new <nom> <racine>) ou lance install."; return }
      $rroot = $roots[0]
    } elseif ($roots.Count -gt 0) {
      $n = Ask-Choix "Dans quelle racine creer '$name' ?" (@($roots) + @("autre chemin (a saisir)")) 1
      if ($n -eq 0) { Write-Host "  Annule : rien n'a ete cree."; return }
      if ($n -eq $roots.Count + 1) {
        $rroot = Ask-Dossier "Dossier parent du projet (chemin)"
        if ($rroot -eq "") { Write-Host "  Annule : rien n'a ete cree."; return }
      } else { $rroot = $roots[$n - 1] }
    } else {
      Write-Host "  Aucune racine n'est configuree : on peut en indiquer une maintenant (elle n'est pas enregistree)."
      $rroot = Ask-Dossier "Dossier parent du projet (chemin)"
      if ($rroot -eq "") { Write-Host "  Annule : rien n'a ete cree."; return }
    }
  } elseif (-not (Test-Path $rroot -PathType Container)) {
    if (-not $wiz) { Write-Host "Racine introuvable : $rroot"; return }
    $rroot = Ask-Dossier "Dossier parent du projet (chemin)" $rroot
    if ($rroot -eq "") { Write-Host "  Annule : rien n'a ete cree."; return }
  }
  $target = Join-Path $rroot $name
  while (Test-Path $target) {
    if (-not $wiz) { Write-Host "'$target' existe deja -> rien n'est cree ni ecrase."; return }
    $n = Ask-Choix ("'$target' existe deja - que faire ?") @("choisir un autre nom","ajouter l'assistant a ce dossier (add)","annuler") 1
    if ($n -eq 1) {
      $name = Ask-Obligatoire "Autre nom"
      if ($name -eq "") { Write-Host "  Annule : rien n'a ete cree."; return }
      while ($name -match '[<>:"/\\|?*]') {
        Write-Host "  Ce nom ne peut pas etre un dossier (< > : / \ | ? * sont interdits)."
        $name = Ask-Obligatoire "Autre nom"
      }
      $target = Join-Path $rroot $name
    } elseif ($n -eq 2) { Cmd-Add $target; return }
    else { Write-Host "  Annule : rien n'a ete cree."; return }
  }
  if ($doc) {
    # Projet sans code (WP-0019) : SEUL le dossier kit est cree (fiche + squelette + phases), pas le kit.
    if (-not (Confirm-Creation $target)) { Write-Host "  Annule : rien n'a ete cree."; return }
    $date = Get-Date -Format "yyyy-MM-dd"
    $utf8 = New-Object System.Text.UTF8Encoding($false)
    $phaseDirs = @(Get-ChildItem -Path (Join-Path $Root "methode/PM2/fr") -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -match '^0[0-9] ' } | ForEach-Object { "$target/$MetaFolder/$($_.Name)" })
    New-Item -ItemType Directory -Force -Path (@("$target/$MetaFolder/backlog","$target/$MetaFolder/logs","$target/$MetaFolder/report","$target/$MetaFolder/registry") + $phaseDirs) | Out-Null
    foreach ($pd in $phaseDirs) { [System.IO.File]::WriteAllText((Join-Path $pd ".gitkeep"), "", $utf8) }
    $fiche = [System.IO.File]::ReadAllText((Join-Path $Root "tools/templates/fiche-projet.md"), [System.Text.Encoding]::UTF8)
    $fiche = $fiche.Replace("{{NOM}}", $name).Replace("{{DATE}}", $date)
    [System.IO.File]::WriteAllText((Join-Path $target "$MetaFolder/fiche.md"), $fiche, $utf8)
    [System.IO.File]::WriteAllText((Join-Path $target "$MetaFolder/logs/.gitkeep"), "", $utf8)
    [System.IO.File]::WriteAllText((Join-Path $target "$MetaFolder/report/.gitkeep"), "", $utf8)
    Write-Host ""
    Write-Host "Projet documentaire cree (sans kit) : $target"
    Write-Host ("  {0}/ a l etat (fiche + squelette + phases 01..05) - le repo ne contient que la couche kit." -f $MetaFolder)
    Write-Host ""
    Write-Host "  Plus tard, si le kit complet est utile : kizuna add <nom>  (zero ecrasement, $MetaFolder conserve)"
    Write-Host "  Prochain pas :"
    Write-Host "    avec l'agent : kizuna add <nom>  puis  cd $target  +  opencode  (test : il annonce la phase)"
    Write-Host "    sans l'agent : ouvrir $MetaFolder/fiche.md et travailler le markdown directement"
    return
  }
  if (-not (Confirm-Creation $target)) { Write-Host "  Annule : rien n'a ete cree."; return }
  New-Item -ItemType Directory -Force -Path $target | Out-Null
  $res = Deploy-Kit -Target $target -Nom $name
  Write-Host ""
  Write-Host "Projet cree : $target"
  Write-Host ("  {0} elements copies, {1} ignores." -f $res.Copied, $res.Skipped.Count)
  foreach ($s in $res.Skipped) { Write-Host ("  - ignore (pre-existant) : {0}" -f $s) }
  Write-Host ""
  Write-Host "  Le projet est MINCE : la doc (projet.md + $MetaFolder/ : l'etat, les phases 01..05, la config de connexion) + le lanceur + le bootstrap."
  Write-Host "  L'outillage (protocole, templates, checklists, harness) vit dans le bundle (le repo assistant), pointe par $MetaFolder/registry/connexions.md."
  Write-Host ""
  Write-Host "  PM2 : 4 phases (Lancement -> Planification -> Execution -> Cloture), chacune cloturee par un gate (checklist)."
  Write-Host "  On attaque par la Lancement. Une phase peut etre sautee, mais le statut le signalera ensuite - a faire par maitrise ou curiosite."
  Write-Host ""
  Write-Host "  Prochain pas : aller dans le projet et lancer l'agent :"
  Write-Host "    cd $target"
  Write-Host "    opencode   (l'agent lit le protocole via opencode.json -> annonce la phase + gate : C'EST LE TEST)"
  Write-Host "  Puis tester :  /ap-statut-projet   (phase + gate + avancement)  -  et dire : ' commence le projet '"
  Write-Host "  Verifier le bundle + le harness :  kizuna sync   (depuis le projet)"
  Write-Host "  Une remarque sur le kit ? Note-la :  kizuna remark '...'  (depuis le projet, remonte au projet assistant)"
  Write-Host "  (ou, sans ouvrir opencode : kizuna commence $name)"
}

# Resolution de la cible de `add` : dossier courant / chemin / nom sous une racine. $null si introuvable.
function Resolve-AddTarget([string]$path) {
  if ([string]::IsNullOrWhiteSpace($path)) { return $null }
  $t = (Resolve-Path $path -ErrorAction SilentlyContinue)
  if ($null -ne $t -and (Test-Path $t.Path -PathType Container)) { return $t.Path }
  foreach ($r in (Get-Racines)) {
    $c = Join-Path $r $path
    if (Test-Path $c -PathType Container) { return (Resolve-Path $c).Path }
  }
  return $null
}

function Cmd-Add([string]$path) {
  $wiz = Test-Wizard
  # Un numero = le numero d'un candidat du scan (N-040) : on reperes les candidats dans le
  # MEME ORDRE que le scan (par racine, puis [A completer] / [Pourraient] / [Sans signal]).
  if ($path -match '^\d+$') {
    # Le numero est DETERMINISTE (re-scan dans l'ordre du scan) : il ne pose aucune question,
    # il fonctionne donc meme en mode non interactif (script/CI) - N-040.
    $n = [int]$path
    Write-Host ""
    Write-Host ("  Le numero {0} vient du scan : je reperes les candidats..." -f $n)
    $cand = @()
    $mfAdd = (Get-MetaFolder)
    $mfNamesAdd = @(Get-MetaNames)
    foreach ($r in (Get-Racines)) {
      if (-not (Test-Path $r -PathType Container)) { continue }
      $dirs = @(Get-ChildItem -Path $r -Directory -Force -ErrorAction SilentlyContinue | Where-Object { $_.Name -notlike '.*' })
      $pCat = @(); $oCat = @(); $lCat = @()
      foreach ($d in $dirs) {
        $hasP = Test-Path (Join-Path $d.FullName "projet.md")
        $hasA = Test-Path (Join-Path $d.FullName "AGENT-projet.md")
        $hasM = $false
        foreach ($mn in $mfNamesAdd) { if (Test-Path (Join-Path $d.FullName $mn)) { $hasM = $true; break } }
        if ($hasP -and $hasM) { continue }
        elseif ($hasP -or $hasA -or $hasM) { $pCat += $d }
        elseif (@(Get-Signaux $d.FullName).Count -gt 0) { $oCat += $d }
        else { $lCat += $d }
      }
      foreach ($x in @($pCat + $oCat + $lCat)) { $cand += $x.FullName }
    }
    if ($cand.Count -lt $n) {
      Write-Host ("  Le numero {0} n'existe pas ({1} candidat(s) reperes) - relancer :  kizuna scan" -f $n, $cand.Count)
      return
    }
    $path = $cand[$n - 1]
    Write-Host ("  -> {0}" -f $path)
  }
  if ([string]::IsNullOrWhiteSpace($path)) {
    if (-not $wiz) { Write-Host "Usage : kizuna add <dossier>"; return }
    # Les candidats : les dossiers des racines qui n'ont PAS encore l'assistant.
    $cands = @()
    foreach ($r in (Get-Racines)) {
      if (-not (Test-Path $r -PathType Container)) { continue }
      foreach ($d in (Get-ChildItem $r -Directory)) {
        if (Test-ProjectDir $d.FullName) { continue }
        $cands += [pscustomobject]@{ Nom = $d.Name; Chemin = $d.FullName }
      }
    }
    $cands = @($cands | Select-Object -First 20)
    Write-Host ""
    Write-Host "  Ajout de l'assistant a un dossier existant (zero ecrasement)."
    $choix = @()
    foreach ($c in $cands) { $choix += ("{0}  ->  {1}" -f $c.Nom, $c.Chemin) }
    $choix += @("saisir un chemin","creer un projet NEUF (new)","annuler")
    $n = Ask-Choix "Quel dossier equiper ?" $choix 1
    if ($n -eq 0 -or $n -eq $choix.Count) { Write-Host "  Annule."; return }
    if ($n -eq $choix.Count - 1) {
      $newNom = Ask-Obligatoire "Nom du projet a creer"
      if ($newNom -eq "") { Write-Host "  Annule."; return }
      Cmd-New $newNom "" $false
      return
    }
    if ($n -eq ($cands.Count + 1)) { $path = Ask-Obligatoire "Chemin du dossier" }
    else { $path = $cands[$n - 1].Chemin }
  }
  $target = Resolve-AddTarget $path
  while ($null -eq $target) {
    if (-not $wiz) { Write-Host "Dossier introuvable : $path (cherche le dossier courant + les racines) - pour un projet NEUF : kizuna new <nom>"; return }
    Write-Host "  Dossier introuvable : $path  (cherche le dossier courant + les racines)"
    $n = Ask-Choix "Que faire ?" @("saisir un autre chemin","creer ce dossier et l'equiper","annuler") 1
    if ($n -eq 0) { Write-Host "  Annule."; return }
    if ($n -eq 1) { $path = Ask-Obligatoire "Chemin du dossier" }
    else {
      $full = ""
      if ([System.IO.Path]::IsPathRooted($path)) { $full = $path }
      else {
        foreach ($r in (Get-Racines)) { if ($full -eq "") { $full = (Join-Path $r $path) } }
        if ($full -eq "") { $full = $path }
      }
      try { New-Item -ItemType Directory -Force -Path $full | Out-Null; $path = $full }
      catch { Write-Host "  Creation impossible : $($_.Exception.Message)"; $path = Ask-Obligatoire "Chemin du dossier" }
    }
    $target = Resolve-AddTarget $path
  }
  if (-not (Test-Path (Join-Path $target "projet.md")) -and -not (Test-Path (Join-Path $target "AGENT-projet.md")) -and -not (Test-Path (Join-Path $target $MetaFolder))) {
    Write-Host "Aucun marqueur d'assistant dans '$target' : ajout dans un dossier vierge (OK)."
  }
  $res = Deploy-Kit -Target $target -Nom (Split-Path $target -Leaf)
  Write-Host ""
  Write-Host "Assistant ajoute (mince) : $target"
  Write-Host ("  {0} elements copies, {1} ignores." -f $res.Copied, $res.Skipped.Count)
  foreach ($s in $res.Skipped) { Write-Host ("  - ignore (pre-existant) : {0}" -f $s) }
  $leaf = Split-Path $target -Leaf
  Write-Host ""
  Write-Host "  Le projet est MINCE : la doc (projet.md + $MetaFolder/ : l'etat, les phases 01..05, la config de connexion) + le lanceur + le bootstrap."
  Write-Host "  L'outillage (protocole, templates, checklists, harness) vit dans le bundle (le repo assistant), pointe par $MetaFolder/registry/connexions.md."
  Write-Host ""
  Write-Host "  PM2 : 4 phases (Lancement -> Planification -> Execution -> Cloture), chacune cloturee par un gate (checklist)."
  Write-Host "  On attaque par la Lancement. Une phase peut etre sautee, mais le statut le signalera ensuite - a faire par maitrise ou curiosite."
  Write-Host ""
  Write-Host "  Prochain pas : aller dans le projet et lancer l'agent :"
  Write-Host "    cd $target"
  Write-Host "    opencode   (l'agent lit le protocole via opencode.json -> annonce la phase + gate : C'EST LE TEST)"
  Write-Host "  Puis tester :  /ap-statut-projet   (phase + gate + avancement)  -  et dire : ' commence le projet '"
  Write-Host "  Verifier le bundle + le harness :  kizuna sync   (depuis le projet)"
  Write-Host "  Une remarque sur le kit ? Note-la :  kizuna remark '...'  (depuis le projet, remonte au projet assistant)"
  Write-Host "  (ou, sans ouvrir opencode : kizuna commence $leaf)"
}

function Cmd-Commence([string]$name) {
  $wiz = Test-Wizard
  $p = $null
  if ([string]::IsNullOrWhiteSpace($name)) {
    if (-not $wiz) { Write-Host "Usage : kizuna commence <nom>"; return }
    $projs = @(Get-Projets)
    if ($projs.Count -eq 0) {
      Write-Host "  Aucun projet dans les racines : on peut en creer un tout de suite."
      $n = Ask-Choix "Que faire ?" @("creer un projet NEUF (new)","annuler") 1
      if ($n -ne 1) { Write-Host "  Annule."; return }
      $name = Ask-Obligatoire "Nom du projet"
      if ($name -eq "") { Write-Host "  Annule."; return }
      Cmd-New $name "" $false
      return
    }
    $x = Ask-Projet "Quel projet ouvrir avec l'agent ?"
    if ($null -eq $x) { Write-Host "  Annule."; return }
    $name = $x.Nom; $p = $x.Chemin
  } else {
    $p = Find-Project $name
  }
  while ($null -eq $p) {
    if (-not $wiz) { Write-Host "Projet '$name' introuvable. Pour le creer : kizuna new ${name}"; return }
    Write-Host "  Projet '$name' introuvable."
    $n = Ask-Choix "Que faire ?" @("le creer maintenant (new)","choisir un projet existant","annuler") 1
    if ($n -eq 0 -or $n -eq 3) { Write-Host "  Annule."; return }
    if ($n -eq 1) { Cmd-New $name "" $false; return }
    $x = Ask-Projet "Quel projet ouvrir avec l'agent ?"
    if ($null -eq $x) { Write-Host "  Annule."; return }
    $name = $x.Nom; $p = $x.Chemin
  }
  if (-not (Get-Command opencode -ErrorAction SilentlyContinue)) {
    if (-not $wiz) { Write-Host "opencode absent. L'installer : npm install -g opencode-ai  (puis relancer)"; return }
    $n = Ask-Choix "opencode n'est pas installe sur cette machine - que faire ?" @("afficher la commande d'installation","afficher le chemin du projet","annuler") 1
    if ($n -eq 1) { Write-Host "  npm install -g opencode-ai   (puis relancer : kizuna commence $name)" }
    elseif ($n -eq 2) { Write-Host "  Projet : $p" }
    else { Write-Host "  Annule." }
    return
  }
  Write-Host ""
  Write-Host "Handoff vers l'agent : demarrage de '$name' dans opencode."
  Write-Host "  (l'agent lit AGENT-projet.md ou $MetaFolder/fiche.md -> annonce la phase -> propose le prochain artefact)"
  Push-Location $p
  try { opencode } finally { Pop-Location }
}

# -- Menu CADRANT (WP-0128, beta-v1) : "kizuna menu" --
# Le menu ne propose pas une liste, il PINCE LE CADRE (tranche 22/12) :
#   dans un projet  -> le CADRAGE : l'annonce 1 ligne (Nom - phase - Methode - Repertoire)
#                      + le gate + la PROCHAINE ACTION (le gate filtre) + les entrees
#                      fixes (memoire, WP-0129) + les activites "a cote" (1 skill = 1 activite)
#   hors projet     -> le portefeuille (projets des racines + etat du gate) + les projets a pousser
# L'etat COMPLET (a confirmer, roles, WPs, git) = la surface "statut" (strict, sans proposition).
# Meme regle que statut/scan : lecture determinee, source unique dans le moteur.

# Memoire des habitudes (WP-0129) : les entrees FIXES (fixe: oui), 2 niveaux :
#   projet   : <projet>/<dossier-kit>/registry/memoire.md
#   instance : ~/.config/openkizuna/memoire.md  (hors git - pattern des capacites, N-023)
# Format : 1 bloc par habitude, la ligne "- <description>" + une ligne "fixe: oui|non" dessous.
function Get-MemoireFixes([string]$p) {
  $out = @()
  $cand = @()
  foreach ($mn in (Get-MetaNames)) { $cand += @{ File = (Join-Path $p "$mn/registry/memoire.md"); Niveau = "projet" } }
  $cand += @{ File = (Join-Path $env:USERPROFILE ".config/openkizuna/memoire.md"); Niveau = "instance" }
  foreach ($c in $cand) {
    if (-not (Test-Path $c.File)) { continue }
    $desc = ""; $fixed = $false
    foreach ($l in [System.IO.File]::ReadAllLines($c.File, [System.Text.Encoding]::UTF8)) {
      if ($l -match '^\s*-\s+(.+)$' -and $l -notmatch '^\s*-\s*(fixe|date|niveau)\s*:') {
        if ($fixed -and $desc -ne "") { $out += [pscustomobject]@{ Desc = $desc; Niveau = $c.Niveau } }
        $desc = $Matches[1].Trim(); $fixed = $false
      } elseif ($l -match '^\s*fixe\s*:\s*oui' -and $desc -ne "") { $fixed = $true }
    }
    if ($fixed -and $desc -ne "") { $out += [pscustomobject]@{ Desc = $desc; Niveau = $c.Niveau } }
  }
  return $out
}

function Cmd-Memoire {
  $p = (Get-Location).Path
  $fixes = @(Get-MemoireFixes $p)
  Write-Host ""
  Write-Host "=== Memoire des habitudes   ($VERSION_MENU) ==="
  $n = 0
  foreach ($x in $fixes) { $n++; Write-Host ("  {0}. {1}   [{2}]" -f $n, $x.Desc, $x.Niveau) }
  if ($n -eq 0) { Write-Host "  (aucune habitude fixe pour l'instant - l'IA alimente la memoire des demandes recurrentes ; la fixation est proposee, jamais decisionne)" }
  Write-Host ""
  $paths = @()
  if (Test-ProjectDir $p) {
    foreach ($mn in (Get-MetaNames)) { $f = Join-Path $p "$mn/registry/memoire.md"; if (Test-Path $f) { $paths += $f } }
  }
  $fi = Join-Path $env:USERPROFILE ".config/openkizuna/memoire.md"
  if (Test-Path $fi) { $paths += $fi }
  foreach ($pp in $paths) { Write-Host ("  fichier : {0}" -f $pp) }
}

function Get-ProjetEtat([string]$p, [bool]$lite = $false) {
  $st = @{ phase = ""; gate = ""; gateCell = ""; avancement = ""; roles = ""; aConfirmer = 0; wps = 0; wpsHautes = ""; dirty = -1 }
  $srcFile = Get-ProjetSource $p
  if (-not (Test-Path $srcFile)) { return $st }
  $fm = Read-Frontmatter $srcFile
  $st["phase"] = "$($fm["phase"])"; $st["gate"] = "$($fm["gate_suivant"])"
  $rl = @()
  foreach ($k in @("sponsor","bm","cp","moe")) { if ($fm[$k] -ne "") { $rl += $k } }
  $st["roles"] = ($rl -join ",")
  # Table d'avancement (section 3) : la ligne de la phase courante (dus/fait + check du gate).
  $cp = "Lan"
  if ($st["phase"] -like "Pla*") { $cp = "Pla" } elseif ($st["phase"] -like "Ex*") { $cp = "Ex" } elseif ($st["phase"] -like "Cl*") { $cp = "Cl" }
  $in3 = $false
  foreach ($l in [System.IO.File]::ReadAllLines($srcFile, [System.Text.Encoding]::UTF8)) {
    if ($l -match '^## 3\.') { $in3 = $true; continue }
    if ($in3 -and $l -match '^## ') { break }
    if ($in3 -and $l.TrimStart().StartsWith("|")) {
      $cells = @(($l -split '\|') | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne "" })
      if ($cells.Count -ge 4 -and $cells[0] -ne "Phase" -and $cells[0] -notmatch '^-+$') {
        $nm = ($cells[0] -replace '\*','').Trim()
        if ($nm -like "$cp*") { $st["avancement"] = $cells[2]; $st["gateCell"] = $cells[3]; break }
      }
    }
  }
  if ($lite) { return $st }
  # [A confirmer] dans les artefacts de phase : les dossiers 0* de la racine (rétro-compat),
  # dans le dossier kit (WP-0112 : _openkizuna/01..05) ET (WP-0040) le kit lui-meme
  # tient les siens sous methode/<M>/<lang>/0*.
  $n = 0
  $pat = '[\u00C0A] confirmer'
  # NB: -like matche la chaine ENTIERE (pas un prefixe) -> le * est obligatoire.
  $phaseDirs = @(Get-ChildItem $p -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -like '0[0-9] *' })
  foreach ($mn in (Get-MetaNames)) {
    $pd2 = Join-Path $p $mn
    if (Test-Path $pd2) {
      $phaseDirs += @(Get-ChildItem $pd2 -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -like '0[0-9] *' })
    }
  }
  $mroot = Join-Path $p "methode"
  if (Test-Path $mroot) {
    $phaseDirs += @(Get-ChildItem $mroot -Directory -Recurse -ErrorAction SilentlyContinue | Where-Object { $_.Name -like '0[0-9] *' })
  }
  foreach ($pd in $phaseDirs) {
    foreach ($f in (Get-ChildItem $pd.FullName -Filter *.md -Recurse -ErrorAction SilentlyContinue | Where-Object { $_.FullName -notmatch 'node_modules' })) {
      $n += ([regex]::Matches([System.IO.File]::ReadAllText($f.FullName, [System.Text.Encoding]::UTF8), $pat).Count)
    }
  }
  $st["aConfirmer"] = $n
  # WPs ouverts (si le dossier est aussi un kit : <dossier-kit>/backlog - multi-noms WP-0112).
  $bl = ""
  foreach ($mn in (Get-MetaNames)) {
    $c = Join-Path $p "$mn/backlog"
    if (Test-Path $c) { $bl = $c; break }
  }
  if ($bl -ne "") {
    $open = 0; $haut = @()
    foreach ($w in (Get-ChildItem $bl -Filter 'WP-*.md' -File -ErrorAction SilentlyContinue)) {
      $wfm = Read-Frontmatter $w.FullName
      if ($wfm["statut"] -in @("a-faire","en-cours")) {
        $open++
        if ($wfm["priorite"] -eq "haute") { $haut += ($w.BaseName -replace '^WP-\d+-?','') }
      }
    }
    $st["wps"] = $open
    $st["wpsHautes"] = ($haut | Select-Object -First 3) -join ", "
  }
  # Repo git : fichiers modifies (dirty).
  if (Test-Path (Join-Path $p ".git")) {
    try {
      $d2 = @(& git -C $p status --porcelain 2>$null | Where-Object { $_ -ne "" })
      $st["dirty"] = $d2.Count
    } catch { $st["dirty"] = -1 }
  }
  return $st
}

function Cmd-Menu {
  $ok1 = [string][char]0x2611
  $ok2 = [string][char]0x2705
  $dash = [string][char]0x2014
  $p = (Get-Location).Path
  if (Test-ProjectDir $p) {
    $st = Get-ProjetEtat $p
    $leaf = Split-Path $p -Leaf
    $green = $st["gateCell"].Contains($ok1) -or $st["gateCell"].Contains($ok2)
    $fm = Read-Frontmatter (Get-ProjetSource $p)
    $gateLbl = $st["gate"]
    if ($gateLbl -eq "") { $gateLbl = "-" }
    Write-Host ""
    # L'annonce 1 ligne (WP-0128) : Nom - phase - Methode - Repertoire
    Write-Host ("{0}  -  {1}  -  {2}  -  {3}" -f $leaf, $st["phase"], $fm["methode"], $p)
    Write-Host ("   (gate : {0})" -f $gateLbl)
    Write-Host ""
    # Le cadre : on est bien sur la cible ? + la prochaine action du projet (le gate filtre)
    if (-not $green) {
      Write-Host ("  Prochaine action : completer le prochain artefact de la phase  ->  commence {0}" -f $leaf)
      Write-Host ("  Gate a valider : methode/PM2/fr/checklists/gate-{0}.md (rien de la phase suivante tant qu'il n'est pas vert)" -f $gateLbl)
    } else {
      Write-Host "  Gate VERT : proposer le passage a la phase suivante (gate_suivant -> phase + 1, a valider)."
    }
    # Les entrees fixes (la memoire des habitudes, WP-0129) - entre le cadre et les activites.
    # NB : @(...) = tableau certain (PS 5.1 : .Count absent sur un objet unique non enveloppe).
    $fixes = @(Get-MemoireFixes $p)
    if ($fixes.Count -gt 0) {
      Write-Host ""
      Write-Host "  Entrees fixes (habitudes apprises) :"
      $nf = 0
      foreach ($x in $fixes) { $nf++; Write-Host ("  {0}. {1}   [{2}]" -f $nf, $x.Desc, $x.Niveau) }
    }
    # Les activites "a cote" (le cadre est souple : on peut en sortir) - 1 skill = 1 activite
    Write-Host ""
    Write-Host "  A cote (les activites) :"
    $na = 0
    # NB (PS 5.1) : pre-calculer la 1re chaine AVANT le tableau - un "-f" en tete de liste
    # absorberait le reste de la liste comme arguments de format (1 seul resultat).
    $a1 = "Completer les documents recommandes  ->  commence {0}   (l'entretien du template)" -f $leaf
    foreach ($x in @($a1,
                     "Ajouter des elements de travail (objectifs, taches)  ->  le plan de travail / le backlog",
                     "Configurer les preferences de l'auxiliaire  ->  configure",
                     "Faire un audit  ->  a venir   (a tracer)",
                     "Preparer une session avec des participants  ->  a venir   (WP-0080)",
                     "Choisir la bonne methode / la bonne activite  ->  le skill de conseil (a venir)")) { $na++; Write-Host ("  {0}. {1}" -f $na, $x) }
    Write-Host ""
    Write-Host "  (l'etat strict : statut   -   la memoire : memoire   -   toutes les commandes : ?)"
    Write-Host "  ($VERSION_MENU)"
  } else {
    Write-Host ""
    Write-Host "=== Menu : portefeuille  (hors projet - au vu de l'etat des racines) ==="
    $roots = @(Get-Racines)
    if ($roots.Count -eq 0) {
      Write-Host "  Aucune racine definie  ->  install.win.ps1 (definir les racines)."
    } else {
      $rows = @()
      foreach ($r in $roots) {
        if (-not (Test-Path $r)) { continue }
        foreach ($d in (Get-ChildItem $r -Directory -ErrorAction SilentlyContinue)) {
          if (-not (Test-ProjectDir $d.FullName)) { continue }
          $st = Get-ProjetEtat $d.FullName $true
          $green = $st["gateCell"].Contains($ok1) -or $st["gateCell"].Contains($ok2)
          $state = "?"
          if ($green) { $state = "gate VERT" }
          elseif ($st["gateCell"] -ne "" -and ($st["gateCell"].StartsWith($dash) -or $st["gateCell"].StartsWith("-"))) { $state = "sans gate" }
          elseif ($st["gateCell"] -ne "") { $state = "gate ROUGE" }
          $rows += [pscustomobject]@{ Nom = $d.Name; Phase = $st["phase"]; Gate = $st["gate"]; Etat = $state }
        }
      }
      if ($rows.Count -eq 0) {
        Write-Host "  Aucun projet trouve dans les racines  ->  scan (les espaces inconnus)."
      } else {
        Write-Host ("  {0,-28} {1,-14} {2,-8} {3}" -f "nom", "phase", "gate", "etat")
        foreach ($row in $rows) { Write-Host ("  {0,-28} {1,-14} {2,-8} {3}" -f $row.Nom, $row.Phase, $row.Gate, $row.Etat) }
        $rouges = @($rows | Where-Object { $_.Etat -eq "gate ROUGE" })
        if ($rouges.Count -gt 0) {
          Write-Host ""
          Write-Host ("  A pousser (gate non vert) : {0} projet(s) :" -f $rouges.Count)
          foreach ($row in ($rouges | Select-Object -First 5)) { Write-Host ("    - {0}   ({1} / {2})" -f $row.Nom, $row.Phase, $row.Gate) }
        }
      }
    }
    $n = 0
    Write-Host ""
    Write-Host "  Actions a envisager :"
    foreach ($x in @("Les espaces inconnus des racines  ->  scan",
                     "La liste des chantiers (nom + methode + phase + gate)  ->  liste   (full : + le scan)",
                     "Le detail d'un projet  ->  statut <nom>",
                     "Travailler un projet avec l'agent  ->  commence <nom>   (ouvre opencode)",
                     "Creer un projet MINCE  ->  new <nom> [racine]   (-doc : sans code)",
                     "Ajouter l'assistant a un projet existant  ->  add <dossier>")) { $n++; Write-Host ("  {0}. {1}" -f $n, $x) }
    Write-Host ""
    Write-Host "  ($VERSION_MENU   -   toutes les commandes : ?)"
  }
}

# -- journal-watch (WP-0049) ---------------------------------------------------------
# Watcher du journal des echanges : ouvre l'editeur de note (config note_editor) a chaque
# creation/modification du journal. Polling 2s (mtime + size). Sans argument = demarrer
# (idempotent) ; -statut ; -stop ; -run = mode interne (process detache).
function Cmd-JournalWatch([string[]]$ex) {
  if ($ex.Count -ge 1 -and $ex[0] -eq "-run") {
    if ($ex.Count -lt 4) { Write-Host "usage (interne): journal-watch -run <journal> <editor> <pidfile>"; return }
    $j = $ex[1]; $ed = $ex[2]; $pf = $ex[3]
    Set-Content -Path $pf -Value $PID -Encoding ASCII
    $last = $null
    if (Test-Path $j) { $fi = Get-Item $j; $last = "$($fi.LastWriteTimeUtc.Ticks):$($fi.Length)" }
    while ($true) {
      Start-Sleep -Seconds 2
      $cur = $null
      if (Test-Path $j) { $fi = Get-Item $j; $cur = "$($fi.LastWriteTimeUtc.Ticks):$($fi.Length)" }
      if ($null -ne $cur -and $cur -ne $last) {
        Start-Process -FilePath $ed -ArgumentList "`"$j`"" -ErrorAction SilentlyContinue
        $last = $cur
      }
      if ($null -eq $cur) { $last = $null }
    }
    return
  }
  $flag = Get-ConfigKey "journal_notepad"
  $editor = Get-ConfigKey "note_editor"
  # journal = du projet courant (ou de la racine du kit si hors projet)
  $p = (Get-Location).Path
  $root = $p
  if (-not (Test-ProjectDir $p)) { $root = $Root }
  $journal = Join-Path $root ((Get-MetaFolder) + "/registry/journal-echanges.md")
  # pidfile deterministe : hash du chemin CANNONIQUE du journal (partage entre PS et bash)
  $hpath = $journal -replace '\\','/'
  $hash = [System.BitConverter]::ToString([System.Security.Cryptography.MD5]::Create().ComputeHash([System.Text.Encoding]::UTF8.GetBytes($hpath))).Replace("-","").Substring(0,12).ToLower()
  $pidfile = Join-Path $env:TEMP "assistant-jw-$hash.pid"
  $sub = ""; if ($ex.Count -ge 1) { $sub = $ex[0] }
  if ($sub -eq "-statut" -or $sub -eq "-stop") {
    $pidv = 0
    if (Test-Path $pidfile) {
      $raw = (Get-Content $pidfile -Raw).Trim()
      if ($raw -match '^\d+$') { $pidv = [int]$raw }
    }
    if ($sub -eq "-statut") {
      if ($pidv -gt 0 -and (Get-Process -Id $pidv -ErrorAction SilentlyContinue)) {
        Write-Host "watcher du journal EN COURS (PID $pidv) : $journal"
      } elseif ($pidv -gt 0) {
        Write-Host "watcher du journal : PID $pidv mort (pidfile stale) - relancer journal-watch"
      } else {
        Write-Host "watcher du journal : PAS en cours ($journal)"
      }
      return
    }
    if ($pidv -gt 0 -and (Get-Process -Id $pidv -ErrorAction SilentlyContinue)) {
      Stop-Process -Id $pidv -ErrorAction SilentlyContinue
      Write-Host "watcher du journal ARRETE (PID $pidv)"
    } elseif ($pidv -gt 0) {
      Write-Host "watcher du journal : deja mort (PID $pidv)"
    } else {
      Write-Host "watcher du journal : rien a arreter"
    }
    Remove-Item $pidfile -Force -ErrorAction SilentlyContinue
    return
  }
  # demarrage (idempotent)
  if ($flag -ne "oui" -and $flag -ne "yes" -and $flag -ne "true" -and $flag -ne "1") {
    Write-Host "journal_notepad n'est pas active dans la config machine (journal_notepad = $flag)"
    Write-Host "  -> ajouter dans .openkizuna.config :  journal_notepad = oui"
    return
  }
  if ($editor -eq "") {
    Write-Host "note_editor manquant dans la config machine (.openkizuna.config)"
    Write-Host "  -> ajouter :  note_editor = <chemin de l'editeur de note>"
    return
  }
  if (Test-Path $pidfile) {
    $raw = (Get-Content $pidfile -Raw).Trim()
    if ($raw -match '^\d+$' -and (Get-Process -Id ([int]$raw) -ErrorAction SilentlyContinue)) {
      Write-Host "watcher du journal DEJA en cours (PID $raw) : $journal"
      return
    }
  }
  $ps1 = Join-Path $Root "kizuna.win.ps1"
  if (-not (Test-Path $ps1)) { $ps1 = Join-Path $Root "kizuna.ps1" }   # bundle ancien (avant 16/12)
  $proc = Start-Process -FilePath "powershell.exe" -ArgumentList @("-NoProfile","-WindowStyle","Hidden","-ExecutionPolicy","Bypass","-File",$ps1,"journal-watch","-run",$journal,$editor,$pidfile) -PassThru
  Start-Sleep -Milliseconds 800
  if (Get-Process -Id $proc.Id -ErrorAction SilentlyContinue) {
    Write-Host "watcher du journal demarre (PID $($proc.Id)) : $journal"
    Write-Host "  -> l'editeur s'ouvrira a chaque creation/modification du journal (polling 2s)"
    Write-Host "  -> arret : kizuna journal-watch -stop   -   statut : kizuna journal-watch -statut"
  } else {
    Write-Host "ATTENTION : demarrage du watcher echoue - relancer journal-watch"
  }
}

# Menu sans arg / "?" (WP-0126) : CONTEXTUEL - le meme test que Cmd-Menu (WP-0039) :
# dans un projet (Test-ProjectDir du CWD) = le menu PROJET (les actions projet seulement ;
# les commandes portefeuille n'ont pas de sens depuis un dossier projet) ; hors projet
# (racine du kit, ~/bin, ...) = le menu COMPLET. Aucune commande n'est supprimee :
# scan/liste/new/add/install restent invocables explicitement depuis un projet.
function Show-Menu {
  if (Test-ProjectDir (Get-Location).Path) { Show-Menu-Projet } else { Show-Menu-Kit }
}

function Show-Menu-Projet {
  $leaf = Split-Path (Get-Location).Path -Leaf
  Write-Host ""
  Write-Host "================================================"
  Write-Host " assistant - menu : $leaf  (projet - sans IA : rapide, gratuit)"
  Write-Host "================================================"
  Write-Host "  PM2 : Lancement -> Planification -> Execution -> Cloture  (1 gate = 1 checklist par phase)"
  Write-Host ""
  Write-Host "  statut               le statut du projet courant (sans argument)"
  Write-Host "  sync [--force-harness]  verifier le bundle (version) + le harness opencode (remplace update - WP-0025)"
  Write-Host "  bootstrap          (re)installer le bundle sur cette machine : pointer / chercher / installer + harness"
  Write-Host "  modules            les modules declares dans modules.json (fetch + merge des skills) - WP-0113/0114/0115"
  Write-Host "  remark <texte>       journal des remarques au vol (remontee au projet assistant)"
  Write-Host "  commence <nom>       -> L'AGENT : ouvre opencode dans le projet (conduite, mode B/C)"
  Write-Host "  menu               le CADRAGE ($VERSION_MENU) : le projet cible + la prochaine action + les entrees fixes + les activites - WP-0128"
  Write-Host "  memoire            la memoire des habitudes apprises (entrees fixes du menu, niveaux instance + projet) - WP-0129"
  Write-Host "  journal-watch [-statut|-stop]  watcher du journal des echanges : ouvre l'editeur (note_editor) a chaque creation/modification - WP-0049"
  Write-Host "  ?                  le menu COMPLET (aussi les commandes portefeuille, qui restent invocables explicitement)"
  Write-Host ""
  Write-Host "  Les commandes portefeuille (scan / liste / new / add / install) vivent dans le BUNDLE (le corps du kit) : depuis la racine du bundle  $Root"
  Write-Host "  Une option manquante ? Elle est demandee (wizard) - jamais un refus.  (WP-0106)"
  Write-Host "  Mode non interactif : ASSISTANT_NO_WIZARD=1   |   Forcer les questions : ASSISTANT_WIZARD=oui"
  Write-Host ""
}

function Show-Menu-Kit {
  Write-Host ""
  Write-Host "================================================"
  Write-Host " assistant - menu  (sans IA : rapide, gratuit)"
  Write-Host "================================================"
  Write-Host "  PM2 : Lancement -> Planification -> Execution -> Cloture  (1 gate = 1 checklist par phase)"
  Write-Host "  methode/ : les methodes (PM2/fr - a venir : PfM2, PMFLEX, SAFe, Scrum, PRINCE2, Lean...)"
  Write-Host ""
  Write-Host "  -- Gerer les projets (depuis le kit ou les racines) --"
  Write-Host "  scan                 les chantiers des racines : assistes (mince / copie complete) / pourraient / sans signal (les candidats portent un numero : add <n>)"
  Write-Host "  liste                les chantiers (nom + methode + phase + gate)"
  Write-Host "  liste full           idem + le scan complet (les candidats a installer)"
  Write-Host "  statut <projet>      phase + gate + avancement d'un projet par son nom"
  Write-Host "  new <nom> [racine] [-doc]   creer un projet MINCE  (-doc = SEUL $MetaFolder, sans outillage : projet sans code)"
  Write-Host "  add <dossier>        ajouter l'assistant (mince) a un dossier existant (ou  add <n> = le numero d'un candidat du scan)   (jamais d'ecrasement)"
  Write-Host "  install.win.ps1      (re)initialiser la config transversale (racines, connexions)"
  Write-Host ""
  Write-Host "  -- Dans un projet (depuis le dossier du projet) --"
  Write-Host "  statut               le statut du projet courant (sans argument)"
  Write-Host "  sync [--force-harness]  verifier le bundle (version) + le harness opencode (remplace update - WP-0025)"
  Write-Host "  bootstrap          (re)installer le bundle sur cette machine : pointer / chercher / installer + harness"
  Write-Host "  modules            les modules declares dans modules.json (fetch + merge des skills) - WP-0113/0114/0115"
  Write-Host "  remark <texte>       journal des remarques au vol (remontee au projet assistant)"
  Write-Host "  commence <nom>       -> L'AGENT : ouvre opencode dans le projet (conduite, mode B/C)"
  Write-Host "  menu               le CADRAGE ($VERSION_MENU) : le projet cible + la prochaine action + les entrees fixes + les activites - WP-0128"
  Write-Host "  memoire            la memoire des habitudes apprises (entrees fixes du menu, niveaux instance + projet) - WP-0129"
  Write-Host "  journal-watch [-statut|-stop]  watcher du journal des echanges : ouvre l'editeur (note_editor) a chaque creation/modification - WP-0049"
  Write-Host "  ? / (aucun arg)      ce menu (toutes les commandes)"
  Write-Host ""
  Write-Host "  Dans un dossier projet, sans arg = le menu PROJET (les actions projet seulement) - WP-0126"
  Write-Host "  Une option manquante ? Elle est demandee (wizard) - jamais un refus.  (WP-0106)"
  Write-Host "  Mode non interactif : ASSISTANT_NO_WIZARD=1   |   Forcer les questions : ASSISTANT_WIZARD=oui"
  Write-Host ""
}

# Modules (WP-0113/0114/0115 v0) : 1 module = 1 repo ; le bundle les met en cache
# sous modules/<repo>/ et les merge : methode/<NOM>/ + .opencode/skills/.
# - modules.json (racine du bundle, versionne) = la liste des modules.
# - Chaque entree : "repo" (nom du repo dans l'org openkizuna) + "org" (facultatif,
#   defaut openkizuna) + "ref" (facultatif, defaut master). URL complete = https://github.com/<org>/<repo>.git
# - La cache (modules/) est gitignoree : le bundle public ne porte que la liste.
# - LIAISON (idempotent) : methode/<nom module.md>/ + skills ; JAMAIS d'ecrasement
#   d'un contenu existant (un module ne surcharge pas le core ni un autre module).
# - Le nom = le champ "nom" du module.md du module (ex. PM2) ; a defaut : le repo
#   sans le prefixe method-/plugin-/practice- ni tirets.
# - Pas de git -> rien n'est casse (message d'avertissement) ; pas de modules.json -> "aucun module".
function Cmd-Modules([switch]$Silent) {
  $list = Join-Path $Root "modules.json"
  if (-not (Test-Path $list)) {
    Write-Host "  Aucun modules.json - aucun module declare (liste vide)."
    return
  }
  # Parseur JSON minimal (le format du kit : des objets plats {"cle" : "valeur"}).
  # Gere l'entree sur 1 ligne ({ "repo" : "x" }) comme multi-lignes.
  $raw = [System.IO.File]::ReadAllText($list, [System.Text.Encoding]::UTF8)
  $entries = @()
  $inEntry = $false; $cur = @{}
  foreach ($line in ($raw -split "`r?`n")) {
    $t = $line.Trim()
    if ($t.StartsWith('{')) { $inEntry = $true; $cur = @{} }
    if ($inEntry -and ($t -match '"(?<k>\w+)"\s*:\s*"(?<v>[^"]*)"')) {
      $cur[$Matches["k"]] = $Matches["v"]
    }
    $tc = $t.TrimEnd(',')
    if ($tc.EndsWith('}')) {
      if ($inEntry) { $entries += $cur }
      $inEntry = $false
    }
  }
  if ($entries.Count -eq 0) {
    Write-Host "  modules.json : liste vide (aucun module)."
    return
  }
  $haveGit = [bool](Get-Command git -ErrorAction SilentlyContinue)
  if (-not $haveGit) {
    Write-Host "  git introuvable : impossible de fetcher les modules (a installer)."
    return
  }
  $cache = Join-Path $Root "modules"
  New-Item -ItemType Directory -Force -Path $cache | Out-Null
  $okN = 0; $skipN = 0
  foreach ($e in $entries) {
    $repo = $e["repo"]; if (-not $repo) { continue }
    $linked = 0
    $org = $e["org"]; if (-not $org) { $org = "openkizuna" }
    $ref = $e["ref"]; if (-not $ref) { $ref = "master" }
    $dir = Join-Path $cache $repo
    if (-not (Test-Path $dir)) {
      Write-Host "  [..] fetch ${org}/${repo} (${ref})"
      & git clone -q --depth 1 --branch $ref "https://github.com/${org}/${repo}.git" $dir 2>$null
      if ($LASTEXITCODE -ne 0) {
        Write-Host "  [!] $repo : clone echoue (offline ? repo absent ?) - module passe."
        continue
      }
    }
    # le nom du module = "nom" du module.md ; sinon le repo sans prefixe/tirets
    $nom = $null
    $md = Join-Path $dir "module.md"
    if (Test-Path $md) {
      $fm = Read-Frontmatter $md
      if ($fm.ContainsKey("nom") -and $fm["nom"] -ne "") { $nom = $fm["nom"] }
    }
    if (-not $nom) { $nom = (($repo -replace '^(method|plugin|practice)-', '') -replace '-', '') }
    # liaison methode/<NOM>/ (idempotent, jamais d'ecrasement)
    $dst = Join-Path $Root "methode/$nom/fr"
    $srcDir = Join-Path $dir "fr"
    if (Test-Path $srcDir) {
      if (-not (Test-Path $dst)) {
        New-Item -ItemType Directory -Force -Path $dst | Out-Null
        $okN++; $linked = 1
      }
      foreach ($e2 in (Get-ChildItem $srcDir -ErrorAction SilentlyContinue)) {
        $t2 = Join-Path $dst $e2.Name
        if (Test-Path $t2) { $skipN++; continue }
        Copy-Item $e2.FullName $t2 -Recurse -Force
        $okN++; $linked = 1
      }
    }
    # liaison skills/ -> .opencode/skills/
    $skSrc = Join-Path $dir "skills"
    if (Test-Path $skSrc) {
      $skDst = Join-Path $Root ".opencode/skills"
      New-Item -ItemType Directory -Force -Path $skDst | Out-Null
      foreach ($s in (Get-ChildItem $skSrc -Directory -ErrorAction SilentlyContinue)) {
        $t2 = Join-Path $skDst $s.Name
        if (Test-Path $t2) { $skipN++; continue }
        Copy-Item $s.FullName $t2 -Recurse -Force
        $okN++; $linked = 1
      }
    }
    if (-not $Silent -or $linked -gt 0) { Write-Host "  [OK] $repo -> methode/$nom (module)" }
  }
  if (-not $Silent -or $okN -gt 0) { Write-Host "  Modules : ${okN} element(s) lie(s), ${skipN} deja present(s) (non ecrases)." }
}

# Auto-liaison des modules declares (silencieuse : fetch seulement des modules
# manquants de la cache ; aucun affichage si tout est deja lie) - WP-0113.
if (Test-Path (Join-Path $Root "modules.json")) {
  try { Cmd-Modules -Silent }
  catch { Write-Host "  [!] modules : liaison automatique en echec (" + $_.Exception.Message + ")" }
}

# -- Dispatch ------------------------------------------------------------------
if ($args.Count -eq 0) { Show-Menu; return }
$c = $args[0] -replace '^[/-]', ''
switch -regex ($c) {
  '^scan$' { Cmd-Scan }
  '^statut$' { Cmd-Statut $args[1] }
  '^new$' {
    # Arguments de `new` : <nom> [racine] [-doc] (l'ordre du flag importe pas)
    $docFlag = $false; $nName = ""; $nRoot = ""
    if ($args.Count -ge 2) {
      foreach ($a in $args[1..($args.Count-1)]) {
        if ($a -eq "-doc") { $docFlag = $true } elseif ($nName -eq "") { $nName = $a } else { $nRoot = $a }
      }
    }
    Cmd-New $nName $nRoot $docFlag
  }
  '^add$' { Cmd-Add $args[1] }
  '^liste$' {
    # liste [full] : full = la liste + le scan complet (les candidats, numero installables) - N-040.
    $full = $false
    if ($args.Count -ge 2 -and $args[1] -eq "full") { $full = $true }
    Show-ProjetListe $full
  }
  '^sync$' { if ($args.Count -ge 2 -and $args[1] -eq "--force-harness") { Cmd-Sync $true } else { Cmd-Sync $false } }
  '^update$' { Write-Host "update est devenu sync (WP-0025 : projet mince - plus de copie locale a resynchroniser)"; if ($args.Count -ge 2 -and $args[1] -eq "--force-harness") { Cmd-Sync $true } else { Cmd-Sync $false } }
  '^bootstrap$' { $ex = @(); if ($args.Count -ge 2) { $ex = @($args[1..($args.Count - 1)]) }; Cmd-Bootstrap $ex }
  '^modules$' { Cmd-Modules }
  '^remark$' {
    # Le texte = le reste des arguments joints (avant : seul le 1er mot etait lu).
    $rmg = ""
    if ($args.Count -ge 2) { $rmg = (@($args[1..($args.Count - 1)]) -join ' ') }
    Cmd-Remarque $rmg
  }
  '^commence$' { Cmd-Commence $args[1] }
  '^menu$' { Cmd-Menu }
  '^memoire$' { Cmd-Memoire }
  '^journal-watch$' { $ex = @(); if ($args.Count -ge 2) { $ex = @($args[1..($args.Count - 1)]) }; Cmd-JournalWatch $ex }
  '^\?$' { Show-Menu-Kit }
  default {
    # WP-0106 : commande inconnue -> on demande l'acte, on ne rale pas.
    if (Test-Wizard) {
      Write-Host ""
      Write-Host ("  Je ne connais pas la commande '{0}'. Dis-moi ce que tu veux faire :" -f $c)
      $cmds = @("scan - les projets des racines",
                "liste - les chantiers (nom + methode + phase + gate)",
                "statut - le detail d'un projet",
                "new - creer un projet MINCE",
                "add - ajouter l'assistant a un dossier existant",
                "commence - ouvrir un projet avec l'agent",
                 "menu - le cadrage (projet cible + prochaine action + entrees fixes + activites)",
                  "memoire - la memoire des habitudes (entrees fixes du menu)",
                 "annuler")
      $n = Ask-Choix "Que veux-tu faire ?" $cmds 1
      switch ($n) {
        1 { Cmd-Scan }
        2 { Show-ProjetListe $false }
        3 { Cmd-Statut "" }
        4 { Cmd-New "" "" $false }
        5 { Cmd-Add "" }
        6 { Cmd-Commence "" }
        7 { Cmd-Menu }
        8 { Cmd-Memoire }
        default { Write-Host "  Annule." }
      }
      return
    }
    Write-Host "Commande inconnue : $c"; Show-Menu
  }
}