# configure.win.ps1 - L'installeur/configurateur de l'openkizuna (WP-0101, tranchage 10/12)
# Nommage par famille d'OS (16/12, WP-0123) : le .win.ps1 = Windows ; P2 tranchee 16/12 :
# pas de renommage des .sh (le .sh est deja Unix) + signpost cross-OS (le garde est juste sous le param).
# L'ancien nom configure.ps1 reste fonctionnel = un shim qui delegue ici (zéro-breaking 16/12).
# Point unique d'ENTREE : un MENU (affichage type wizard). Chaque panneau s'ouvre sur un
# texte "pourquoi" (docs/portail/*.md) puis DELEGUE a l'outil existant : le portail
# ne reimplemente RIEN, il oriente.
#
# Principe 10/12 : les options de ligne de commande sont des PRE-REPONSES au menu,
# pas un mode parallele. -Option 2 ouvre directement le panneau 2 ; -Projet / -Nom /
# -Dossier / -Doc pre-repondent la question du panneau. Le menu reste la seule interface.
#
# Pure ASCII (Windows PowerShell 5.1 lit les .ps1 en ANSI sans BOM UTF-8).
# macOS / Linux : ./configure.sh (logique identique).
#
# Usage :
#   .\configure.win.ps1                       le menu
#   .\configure.win.ps1 -Option 2             directement le panneau 2 (portefeuille)
#   .\configure.win.ps1 -Projet openproject   panneau 7 (un chantier en particulier)
#   .\configure.win.ps1 -Nom mon-activite     panneau 8 (creer un chantier)
#   .\configure.win.ps1 -Dossier C:\x\y       panneau 9 (activer un dossier)
#   .\configure.win.ps1 -Doc install          panneau 10 (ouvrir une doc)
#   .\configure.ps1 -Portefeuille         alias de -Option 2 (comme -Installation, -Chantiers, -Participer)

param(
  [int]$Option = 0,
  [string]$Projet = "",
  [string]$Nom = "",
  [string]$Dossier = "",
  [string]$Doc = "",
  [switch]$Installation,
  [switch]$Portefeuille,
  [switch]$Chantiers,
  [switch]$Participer
)

# Signpost cross-OS (P2' 16/12, WP-0123) : .win.ps1 sur non-Windows (pwsh) -> renvoi
# vers l'entry-point Unix (ce n'est pas l'OS de ce script, on indique le bon).
if ($PSVersionTable.PSVersion.Major -ge 6 -and -not $IsWindows) {
  Write-Host "Non-Windows detected: use the Unix entry point - configure.sh"
  exit 1
}
$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
# Moteur + wizard (16/12 WP-0123) : les noms neufs .win.ps1 d'abord ; le shim kizuna.ps1 /
# install.ps1 reste valide (zéro-breaking) -> tout appelant (bundle ancien ou deploye) passe.
$Assistant = Join-Path $Root "kizuna.win.ps1"
if (-not (Test-Path $Assistant)) { $Assistant = Join-Path $Root "kizuna.ps1" }
$Install = Join-Path $Root "install.win.ps1"
if (-not (Test-Path $Install)) { $Install = Join-Path $Root "install.ps1" }
$PortailDir = Join-Path $Root "docs/portail"

# Les switches = des alias de pre-reponse du menu (10/12 : les options servent juste
# a pre-repondre au menu).
if ($Installation) { $Option = 1 }
if ($Portefeuille) { $Option = 2 }
if ($Chantiers) { $Option = 7 }
if ($Participer) { $Option = 11 }

# --- Config machine (lecture seule) --------------------------------------------
# Meme format que install.win.ps1 / kizuna.win.ps1 (le 1er fichier trouve fait foi).
function Get-ConfigPath {
  foreach ($cn in @(".openkizuna.config", "openkizuna.config", "openkizuna.config.md", ".assistant.config", "assistant.config", "assistant.config.md")) {
    $p = Join-Path $Root $cn
    if (Test-Path $p) { return $p }
  }
  return $null
}
function Get-ConfValue([string]$cfg, [string]$key) {
  if ($null -eq $cfg) { return "" }
  foreach ($l in (Get-Content $cfg -Encoding UTF8)) {
    if ($l -match '^\s*' + [regex]::Escape($key) + '\s*=\s*(.+)$') { return $Matches[1].Trim() }
  }
  return ""
}
function Get-RacinesCfg([string]$cfg) {
  $line = Get-ConfValue $cfg "racines"
  if ($line -eq "" -or $line -eq "aucune") { return @() }
  $paths = @([regex]::Matches($line, '(?:^|; )([^\(]+) \(') | ForEach-Object { $_.Groups[1].Value.Trim() } | Where-Object { $_ -ne "" })
  if ($paths.Count -eq 0) {
    $paths = @($line -split '\s;\s' | ForEach-Object { $_.Trim().Trim('"') } | Where-Object { $_ -ne "" -and $_ -ne "aucune" })
  }
  return $paths
}
function Get-MetaFolderCfg([string]$cfg) {
  $v = Get-ConfValue $cfg "meta_folder"
  if ($v -eq "") { return "_openkizuna" }
  return $v
}
# Les noms du dossier kit reconnus par lecture (WP-0112, 12/12 — compat zéro-breaking).
function Get-MetaNamesCfg([string]$cfg) {
  $names = @()
  $cur = (Get-MetaFolderCfg $cfg)
  if ($cur -ne "") { $names += $cur }
  foreach ($n in @("_openkizuna","_meta","_projet")) {
    if ($names -notcontains $n) { $names += $n }
  }
  return $names
}
function Read-FrontmatterKey([string]$file, [string]$key) {
  if (-not (Test-Path $file)) { return "" }
  try {
    $txt = [System.IO.File]::ReadAllText($file, [System.Text.Encoding]::UTF8)
    if ($txt -match "(?m)^---[ \t]*\r?\n([\s\S]*?)\r?\n---") {
      foreach ($l in ($Matches[1] -split "`r?`n")) {
        if ($l -match ('^' + [regex]::Escape($key) + '[ \t]*:[ \t]*(.*)$')) {
          $v = $Matches[1].Trim()
          if ($v.Length -ge 2 -and (($v.StartsWith('"')) -or ($v.StartsWith("'")))) { $v = $v.Substring(1, $v.Length - 2) }
          return $v
        }
      }
    }
  } catch { }
  return ""
}

# --- Wizard (famille WP-0106 : ne rale pas, demande) ---------------------------
# Aucune question quand personne ne peut repondre (stdin redirige / agent / CI) :
# on garde alors le message d'usage, non bloquant.
#   CONFIGURE_NO_WIZARD=1   -> jamais de question (mode deterministe)
#   CONFIGURE_WIZARD=oui    -> toujours (tests, demo, stdin redirige)
function Test-Wizard {
  $off = "$env:CONFIGURE_NO_WIZARD"; $on = "$env:CONFIGURE_WIZARD"
  if ($off -in @("1", "oui", "yes", "true", "on")) { return $false }
  if ($on -in @("1", "oui", "yes", "true", "on")) { return $true }
  try { if ([Console]::IsInputRedirected) { return $false } } catch { }
  return $true
}
function Ask-Texte([string]$q, [string]$defaut = "") {
  $suf = ""
  if (-not [string]::IsNullOrWhiteSpace($defaut)) { $suf = "  [Entree = $defaut]" }
  $r = Read-Host ("  " + $q + $suf)
  if ($null -eq $r) { return $null }
  if ($r.Trim() -eq "") { return $defaut }
  return $r.Trim()
}
function Yn([string]$defaut, [string]$q) {
  $a = Read-Host ("  " + $q + " [Entree = $defaut]")
  if ([string]::IsNullOrWhiteSpace($a)) { $a = $defaut }
  if ($a -match '^[yYoO]') { return $true } else { return $false }
}

# --- Delegations ----------------------------------------------------------------
# Le portail DELEGUE : le travail est fait par l'outil existant (kizuna.win.ps1 /
# install.win.ps1), jamais reimplmente ici.
function Run-Assistant([string[]]$cmd) {
  Write-Host ""
  Write-Host ("  -> kizuna " + ($cmd -join " "))
  & $Assistant @cmd
}
function Run-Install {
  Write-Host ""
  Write-Host "  -> install.win.ps1 (le wizard de configuration machine)"
  & $Install
}
# Le texte "pourquoi" du panneau : lu du .md (le .ps1 reste ASCII pur ;
# les textes sont valides par le sponsor - WP-0100).
function Show-Pourquoi([int]$n, [string]$titre) {
  # Nouvelle page : clear a l'ouverture du panneau (12/12 : le panneau 2 n'ouvrait
  # pas de page) - meme garde-fou que Page-H de install.win.ps1 (si sortie redirigee, pas de clear).
  if (-not [Console]::IsOutputRedirected) { try { [Console]::Clear() | Out-Null } catch { } }
  Write-Host ""
  Write-Host "================================================"
  Write-Host (" " + $titre)
  Write-Host "================================================"
  $f = Join-Path $PortailDir ("{0:D2}-pourquoi.md" -f $n)
  if (Test-Path $f) {
    foreach ($l in [System.IO.File]::ReadAllLines($f, [System.Text.Encoding]::UTF8)) {
      Write-Host ("  " + $l)
    }
  }
}
function Get-Chantiers {
  # Un chantier = un sous-dossier d'une racine avec un marqueur (projet.md ou <dossier-kit>/fiche.md).
  $res = @(); $seen = @{}
  $mfs = Get-MetaNamesCfg $ConfigPath
  foreach ($r in (Get-RacinesCfg $ConfigPath)) {
    if (-not (Test-Path $r -PathType Container)) { continue }
    foreach ($d in (Get-ChildItem $r -Directory -Force -ErrorAction SilentlyContinue)) {
      if ($d.Name -like ".*") { continue }
      $hasP = Test-Path (Join-Path $d.FullName "projet.md")
      $hasM = $false
      foreach ($mf in $mfs) { if (Test-Path (Join-Path $d.FullName "$mf/fiche.md")) { $hasM = $true; break } }
      if (-not ($hasP -or $hasM)) { continue }
      $full = (Resolve-Path $d.FullName).Path
      if ($seen.ContainsKey($full)) { continue }
      $seen[$full] = $true
      $res += [pscustomobject]@{ Nom = $d.Name; Chemin = $full }
    }
  }
  return $res
}
function Get-Candidats {
  # Un candidat = un sous-dossier d'une racine SANS marqueur (l'openkizuna n'y est pas).
  # Meme logique que les candidats de `kizuna add` (sans argument) - batch.
  $res = @(); $seen = @{}
  $mfs = Get-MetaNamesCfg $ConfigPath
  foreach ($r in (Get-RacinesCfg $ConfigPath)) {
    if (-not (Test-Path $r -PathType Container)) { continue }
    foreach ($d in (Get-ChildItem $r -Directory -Force -ErrorAction SilentlyContinue)) {
      if ($d.Name -like ".*") { continue }
      if (Test-Path (Join-Path $d.FullName "projet.md")) { continue }
      $hasM = $false
      foreach ($mf in $mfs) { if (Test-Path (Join-Path $d.FullName "$mf/fiche.md")) { $hasM = $true; break } }
      if ($hasM) { continue }
      $full = (Resolve-Path $d.FullName).Path
      if ($seen.ContainsKey($full)) { continue }
      $seen[$full] = $true
      $res += [pscustomobject]@{ Nom = $d.Name; Chemin = $full }
    }
  }
  return $res
}

$ConfigPath = Get-ConfigPath

# --- Les panneaux ----------------------------------------------------------------
function Panel-Installation {
  Show-Pourquoi 1 "Gerer l'installation de l'openkizuna"
  if (-not (Test-Wizard)) { Write-Host "  (pas de saisie possible ici - relancer en mode interactif ou passer CONFIGURE_WIZARD=oui)"; return }
  Run-Install
}

function Panel-Portefeuille {
  Show-Pourquoi 2 "Gerer le portefeuille (connaitre les espaces de travail + y placer l'openkizuna)"
  if (-not (Test-Wizard)) {
    Write-Host "  (ce portefeuille utilise aussi l'openkizuna, par defaut sur PfM2 : un espace de travail 'portefeuille' distinct)"
    return
  }
  while ($true) {
    Write-Host ""
    Write-Host "  1. Voir les espaces de travail des racines (kizuna scan)"
    Write-Host "  2. Placer l'openkizuna dans des espaces de travail (batch, zero ecrasement)"
    Write-Host "  3. Revenir au menu"
    $r = Ask-Texte "Choix" "3"
    if ($null -eq $r) { return }
    if ($r -eq "3" -or $r -eq "0") { return }
    if ($r -eq "1") { Run-Assistant @("scan"); continue }
    if ($r -eq "2") {
      # Placement batch : candidats = sous-dossiers des racines sans marqueur.
      $cands = @(Get-Candidats)
      if ($cands.Count -eq 0) { Write-Host "  Aucun candidat (tous les sous-dossiers des racines sont deja assistes, ou aucune racine definie)."; continue }
      Write-Host ""
      Write-Host ("  Espaces de travail sans openkizuna ({0}) :" -f $cands.Count)
      for ($i = 0; $i -lt $cands.Count; $i++) { Write-Host ("    {0,2}. {1}   [{2}]" -f ($i + 1), $cands[$i].Nom, $cands[$i].Chemin) }
      Write-Host "  Selection : tous / numeros separes par espace / chemin colle / aucun"
      $sel = @()
      while ($true) {
        $s = Ask-Texte "Quels espaces de travail equiper ?" "aucun"
        if ($null -eq $s) { return }
        if ($s -eq "aucun") { $sel = @(); break }
        if ($s -eq "tous") { $sel = @($cands | ForEach-Object { $_.Chemin }); break }
        if ($s -match '^[A-Za-z]:[\\/]' -or $s -match '^[\\/]' -or $s -match '^~') {
          $p = $s.Trim('"')
          if (Test-Path $p -PathType Container) { $sel = @((Resolve-Path $p).Path) } else { Write-Host "   dossier introuvable : $p" }
          break
        }
        $ok = $true; $tmp = @()
        foreach ($t in @($s -split '\s+' | Where-Object { $_ -ne "" })) {
          if ($t -match '^\d+$') {
            $i = [int]$t - 1
            if ($i -ge 0 -and $i -lt $cands.Count) { $tmp += $cands[$i].Chemin } else { $ok = $false; Write-Host ("   '{0}' hors liste (1..{1})" -f $t, $cands.Count) }
          } else { $ok = $false; Write-Host ("   '{0}' : numero, tous, chemin ou aucun" -f $t) }
        }
        if ($ok -and $tmp.Count -gt 0) { $sel = $tmp; break }
      }
      if ($sel.Count -eq 0) { Write-Host "  (rien a placer)"; continue }
      if (-not (Yn "o" ("Activer l'openkizuna dans {0} espace(s) de travail ?" -f $sel.Count))) { continue }
      $done = 0; $ko = 0
      foreach ($p in $sel) {
        try {
          & $Assistant "add" $p
          if (Test-Path (Join-Path $p "projet.md")) { $done++ } else { $ko++ }
        } catch {
          Write-Host ("  (erreur sur {0} : {1})" -f $p, $_.Exception.Message)
          $ko++
        }
      }
      Write-Host ""
      Write-Host ("  Place : {0} - Echec : {1}" -f $done, $ko)
      continue
    }
    Write-Host "  (3 = revenir au menu)"
  }
}

function Panel-Plugins {
  Show-Pourquoi 3 "Gerer les plugins (connecteurs)"
  Write-Host ""
  $tools = Join-Path $Root "tools"
  if (Test-Path $tools) {
    Write-Host "  Connecteurs livres dans le bundle (tools/) :"
    foreach ($d in (Get-ChildItem $tools -Directory -ErrorAction SilentlyContinue)) {
      Write-Host ("    - {0}" -f $d.Name)
    }
  } else {
    Write-Host "  (dossier tools/ absent dans ce bundle)"
  }
  Write-Host "  Etat de la config machine (ce qui est branche) :"
  foreach ($k in @("openproject", "superproductivity", "github_issue", "gitlab_issue")) {
    $v = Get-ConfValue $ConfigPath $k
    if ($v -eq "") { $v = "-" }
    Write-Host ("    {0,-18} {1}" -f $k, $v)
  }
  Write-Host "  -> la synchronisation se fait depuis un chantier :  kizuna sync"
  Write-Host "  -> le contrat de connecteur (verify/plan/audit/sync) : WP-0077 (a venir)"
}

function Panel-Skills {
  Show-Pourquoi 4 "Gerer les skills"
  Write-Host ""
  $dir = Join-Path $Root ".opencode/skills"
  if (Test-Path $dir) {
    $s = @(Get-ChildItem $dir -Directory -ErrorAction SilentlyContinue)
    Write-Host ("  Skills du bundle ({0}) : .opencode/skills/" -f $s.Count)
    foreach ($d in $s) { Write-Host ("    - {0}" -f $d.Name) }
  } else {
    Write-Host "  (dossier .opencode/skills absent dans ce bundle)"
  }
  $cmd = Join-Path $Root ".opencode/commands"
  if (Test-Path $cmd) {
    $c = @(Get-ChildItem $cmd -File -ErrorAction SilentlyContinue)
    Write-Host ""
    Write-Host ("  Slash-commands du bundle ({0}) : .opencode/commands/" -f $c.Count)
  }
  Write-Host "  -> les skills vivent dans le bundle et sont deployees dans un projet par :  kizuna sync"
}

function Panel-Methodes {
  Show-Pourquoi 5 "Gerer les methodes"
  Write-Host ""
  $m = Join-Path $Root "methode"
  if (Test-Path $m) {
    Write-Host "  Methodes du bundle (methode/) :"
    foreach ($d in (Get-ChildItem $m -Directory -ErrorAction SilentlyContinue)) { Write-Host ("    - {0}" -f $d.Name) }
  } else {
    Write-Host "  (dossier methode/ absent dans ce bundle)"
  }
  Write-Host ""
  Write-Host "  Methode active par chantier (frontmatter methode: de projet.md) :"
  $projs = @(Get-Chantiers)
  if ($projs.Count -eq 0) { Write-Host "    (aucun chantier trouve dans les racines)" }
  foreach ($p in $projs) {
    $meth = Read-FrontmatterKey (Join-Path $p.Chemin "projet.md") "methode"
    if ($meth -eq "") { $meth = "methode non declaree" }
    Write-Host ("    {0,-28} {1}" -f $p.Nom, $meth)
  }
}

function Panel-Pratiques {
  Show-Pourquoi 6 "Gerer les pratiques"
  Write-Host ""
  Write-Host "  A VENIR - WP-0102 (boite a outils BABOK) + dimension 5 de la decision 27/11."
  Write-Host "  Une pratique = un outil d'action sans flux (RACI, SWOT, standup, ...) -"
  Write-Host "  pas une methode (une methode prescrit un flux). Les methodes : panneau 5."
}

function Panel-Chantier([string]$nom) {
  Show-Pourquoi 7 "Un chantier en particulier"
  if ($nom -eq "") {
    if (-not (Test-Wizard)) {
      Write-Host "  (usage : configure.win.ps1 -Projet <nom>   -  les noms : kizuna liste)"
      return
    }
    $nom = Ask-Texte "Chantier (nom du dossier)" ""
    if ($null -eq $nom -or $nom.Trim() -eq "") { return }
    $nom = $nom.Trim()
  }
  Run-Assistant @("statut", $nom)
  if (Test-Wizard) {
    if (Yn "n" "L'ouvrir avec l'agent (kizuna commence) ?") { Run-Assistant @("commence", $nom) }
  }
}

function Panel-Creer([string]$nom) {
  Show-Pourquoi 8 "Creer un chantier (projet) neuf"
  $n = $nom
  if ($n -eq "") {
    if (-not (Test-Wizard)) {
      Write-Host "  (usage : configure.win.ps1 -Nom <nom>   -  delegation : kizuna new <nom>)"
      return
    }
    $n = Ask-Texte "Nom du chantier a creer" ""
    if ($null -eq $n -or $n.Trim() -eq "") { return }
    $n = $n.Trim()
  }
  Run-Assistant @("new", $n)
}

function Panel-Activer([string]$dossier) {
  Show-Pourquoi 9 "Activer l'openkizuna dans un dossier"
  $d = $dossier
  if ($d -eq "") {
    if (-not (Test-Wizard)) {
      Write-Host "  (usage : configure.win.ps1 -Dossier <chemin>   -  delegation : kizuna add <chemin>)"
      return
    }
    $d = Ask-Texte "Dossier a activer (chemin)" ""
    if ($null -eq $d -or $d.Trim() -eq "") { return }
    $d = $d.Trim().Trim('"')
  }
  Run-Assistant @("add", $d)
}

function Panel-Doc([string]$doc) {
  Show-Pourquoi 10 "Consulter la documentation"
  $d = Join-Path $Root "docs"
  if (-not (Test-Path $d)) { Write-Host "  (dossier docs/ absent dans ce bundle)"; return }
  $files = @(Get-ChildItem $d -File -Filter "*.md" | Sort-Object Name)
  Write-Host ""
  Write-Host "  Documentation (docs/) :"
  for ($i = 0; $i -lt $files.Count; $i++) { Write-Host ("    {0,2}. {1}" -f ($i + 1), $files[$i].Name) }
  if (-not (Test-Wizard)) { return }
  $r = Ask-Texte "Doc a ouvrir (numero, nom, ou Entree pour fermer)" ""
  if ($null -eq $r) { return }
  $r = $r.Trim()
  if ($r -eq "") { return }
  $f = $null
  if ($r -match '^\d+$') {
    $i = [int]$r - 1
    if ($i -ge 0 -and $i -lt $files.Count) { $f = $files[$i].FullName }
  } else {
    $f = Join-Path $d $r
    if (-not (Test-Path $f)) { $f = Join-Path $d ($r + ".md") }
    if (-not (Test-Path $f)) { Write-Host "  doc introuvable : $r"; return }
  }
  Invoke-Item $f
}

function Panel-Participer {
  Show-Pourquoi 11 "Participer au projet openkizuna"
  if (-not (Test-Wizard)) { return }
  Write-Host ""
  Write-Host "  1. Noter une remarque au vol (kizuna remark)"
  Write-Host "  2. Voir les issues GitHub (gh / le repo)"
  Write-Host "  3. Revenir au menu"
  $r = Ask-Texte "Choix" "3"
  if ($null -eq $r) { return }
  if ($r -eq "1") {
    $t = Ask-Texte "Remarque (un texte court)" ""
    if ($null -eq $t -or $t.Trim() -eq "") { return }
    Run-Assistant @("remark", $t.Trim())
  } elseif ($r -eq "2") {
    $repo = Get-ConfValue $ConfigPath "github_repo"
    if ($repo -ne "" -and $repo -ne "?") {
      $url = "https://github.com/$repo"
      Write-Host "  -> $url/issues"
      try { Start-Process $url/issues } catch { }
    } else {
      Write-Host "  (repo github non declare dans la config machine - panneau 1)"
    }
  }
}

# --- Le menu --------------------------------------------------------------------
$Titres = @(
  "Gerer l'installation de l'openkizuna",
  "Gerer le portefeuille (connaitre les espaces de travail + y placer l'openkizuna)",
  "Gerer les plugins (connecteurs)",
  "Gerer les skills",
  "Gerer les methodes",
  "Gerer les pratiques",
  "Un chantier en particulier",
  "Creer un chantier (projet) neuf",
  "Activer l'openkizuna dans un dossier",
  "Consulter la documentation",
  "Participer au projet openkizuna"
)
function Invoke-Panel([int]$n) {
  switch ($n) {
    1 { Panel-Installation }
    2 { Panel-Portefeuille }
    3 { Panel-Plugins }
    4 { Panel-Skills }
    5 { Panel-Methodes }
    6 { Panel-Pratiques }
    7 { Panel-Chantier $Projet }
    8 { Panel-Creer $Nom }
    9 { Panel-Activer $Dossier }
    10 { Panel-Doc $Doc }
    11 { Panel-Participer }
  }
}
function Show-Menu {
  Write-Host ""
  Write-Host "================================================"
  Write-Host " CONFIGURE - installeur/configurateur de l'openkizuna"
  Write-Host "================================================"
  Write-Host " Le menu est l'interface : chaque panneau s'ouvre sur le pourquoi"
  Write-Host " puis delegue a l'outil existant (le portail ne reimplemente rien)."
  Write-Host (" Bundle   : {0}" -f $Root)
  Write-Host (" Config   : {0}" -f $(if ($null -ne $ConfigPath) { $ConfigPath } else { "(absente - panneau 1)" }))
  Write-Host ""
  for ($i = 0; $i -lt $Titres.Count; $i++) { Write-Host ("  {0,2}. {1}" -f ($i + 1), $Titres[$i]) }
  Write-Host "   0. quitter"
}

$wizard = Test-Wizard
$direkt = $false
if ($Option -ge 1 -and $Option -le $Titres.Count) {
  Invoke-Panel $Option
  $direkt = $true
}
elseif ($Projet -ne "") { Invoke-Panel 7; $direkt = $true }
elseif ($Nom -ne "") { Invoke-Panel 8; $direkt = $true }
elseif ($Dossier -ne "") { Invoke-Panel 9; $direkt = $true }
elseif ($Doc -ne "") { Invoke-Panel 10; $direkt = $true }
if ($direkt -and -not $wizard) { return }
if (-not $wizard) {
  if ($Option -eq 0) { Show-Menu }
  Write-Host ""
  Write-Host "  (mode non interactif : choisir un panneau avec -Option <n>, 1..11 - ou -Projet / -Nom / -Dossier / -Doc - ou relancer en interactif)"
  return
}
while ($true) {
  Show-Menu
  $r = Read-Host "  Choix (1..11, 0 = quitter)"
  if ($null -eq $r) { break }
  $r = $r.Trim()
  if ($r -eq "0" -or $r -eq "q" -or $r -eq "") { break }
  if ($r -match '^\d+$') {
    $n = [int]$r
    if ($n -ge 1 -and $n -le $Titres.Count) { Invoke-Panel $n; continue }
  }
  Write-Host "  (numero entre 1 et 11, ou 0 pour quitter)"
}
