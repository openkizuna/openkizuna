# install.win.ps1 - SETUP de l'espace de travail openkizuna
# Nommage par famille d'OS (16/12, WP-0123) : le .win.ps1 = Windows ; P2 tranchee 16/12 :
# pas de renommage des .sh (le .sh est deja Unix) + signpost cross-OS (le garde est sous le header).
# L'ancien nom install.ps1 reste fonctionnel = un shim qui delegue ici (zéro-breaking 16/12).
# Pure ASCII (Windows PowerShell 5.1 lit les .ps1 en ANSI sans BOM UTF-8).
# Sans dependance externe : PowerShell natif (Windows PowerShell 5.1+ / pwsh).
# Idempotent : relanchable, re-ecrit son bloc de config sans ecraser le reste.
# macOS / Linux : lancer ./install.sh (logique identique).
#
# Usage : .\install.win.ps1   (ou : powershell -ExecutionPolicy Bypass -File .\install.win.ps1)
#
# Principe racines (WP-0005) : pas de "vault" monolithe. Le kit s'appuie sur les
# RACINES de projets (1..N). Il ne demande JAMAIS de reorganiser des dossiers
# existants : il les liste, tu valides, et il n'ajoute que manifeste + _openkizuna/.

# Signpost cross-OS (P2' 16/12, WP-0123) : .win.ps1 sur non-Windows (pwsh) -> renvoi
# vers l'entry-point Unix (ce n'est pas l'OS de ce script, on indique le bon).
if ($PSVersionTable.PSVersion.Major -ge 6 -and -not $IsWindows) {
  Write-Host "Non-Windows detected: use the Unix entry point - install.sh"
  exit 1
}
$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$RegDir = Join-Path $Root "_openkizuna/registry"
$OldConn = Join-Path $RegDir "connexions.md"   # bloc wizard ANCIEN (migration WP-0017)

# --- Config machine (WP-0017) ---------------------------------------------------
# Fichier de config a la RACINE du kit (gitignored), entierement genere par le wizard.
# 3 noms possibles, le code lit/ecrit le 1er qui existe (defaut : .openkizuna.config) ;
# les 3 noms legacy 11/12 (assistant.config...) restent LUS (zero breaking) mais JAMAIS ecrits :
#   .openkizuna.config  (defaut, cache)  |  openkizuna.config  |  openkizuna.config.md
$Config = $null
foreach ($c in @(".openkizuna.config", "openkizuna.config", "openkizuna.config.md", ".assistant.config", "assistant.config", "assistant.config.md")) {
  if (Test-Path (Join-Path $Root $c)) { $Config = Join-Path $Root $c; break }
}
if ($null -eq $Config) { $Config = Join-Path $Root ".openkizuna.config" }
$EnvFile = Join-Path $Root ".openkizuna-projet.env"   # secrets (gitignored)

# --- Reprise de la config existante (WP-0097) ----------------------------------
# "chemin (qualificatif) ; chemin2 (qualificatif2)" -> objets { Path ; Note }.
# La qualif est le DERNIER "(...)" : un chemin peut contenir des parentheses
# (ex. "C:\Program Files (x86)") sans casser la lecture.
function Split-RootEntries([string]$line) {
  $res = @()
  if ([string]::IsNullOrWhiteSpace($line) -or $line.Trim() -eq "aucune") { return $res }
  foreach ($part in ($line -split '\s;\s')) {
    $t = $part.Trim()
    if ($t -eq "") { continue }
    $p = $t; $note = ""
    $m = [regex]::Match($t, '^(.*)\s+\(([^()]*)\)$')
    if ($m.Success) { $p = $m.Groups[1].Value.Trim(); $note = $m.Groups[2].Value.Trim() }
    if ($p -ne "") { $res += [pscustomobject]@{ Path = $p; Note = $note } }
  }
  return $res
}

# Upsert d'une variable dans le .env SANS jamais afficher la valeur.
function Upsert-Env([string]$file, [string]$var, [string]$val) {
  if (-not (Test-Path $file)) {
    [System.IO.File]::WriteAllText($file, "# openkizuna - secrets (genere par le setup - gitignored, ne JAMAIS commit)`n", (New-Object System.Text.UTF8Encoding($false)))
  }
  $pattern = "^(\s*)${var}(\s*)=.*$"
  if (Select-String -Path $file -Pattern "^\s*${var}\s*=" -Quiet) {
    $lines = @(Get-Content $file -Encoding UTF8)
    $out = foreach ($l in $lines) { if ($l -match "^\s*${var}\s*=.*$") { "${var}=${val}" } else { $l } }
    [System.IO.File]::WriteAllLines($file, $out, (New-Object System.Text.UTF8Encoding($false)))
  } else {
    Add-Content -Path $file -Value "${var}=${val}" -Encoding UTF8
  }
}

# --- Migration WP-0017 : le bloc wizard de l'ancien registre a demenage --------
if ((Test-Path $OldConn) -and (Select-String -Path $OldConn -Pattern "wizard:start" -Quiet)) {
  # 1) le token pose dans token_env (valeur longue, pas un nom de variable court) -> .env
  $oldTok = $null
  $m = Select-String -Path $OldConn -Pattern 'token_env:\s*([A-Za-z0-9_-]+)' | Select-Object -First 1
  if ($m) { $oldTok = $m.Matches[0].Groups[1].Value }
  if ($oldTok -and $oldTok -match '^[A-Za-z0-9_-]{32,}$') {
    Upsert-Env $EnvFile "OP_API_TOKEN" $oldTok
    Write-Host " Migration : le token de l'ancien registre est deplace dans .openkizuna-projet.env (variable OP_API_TOKEN)."
  }
  # 2) le registre ne garde que le registre de projet (la config machine -> fichier a la racine)
  Set-Content -Path $OldConn -Encoding UTF8 -Value @(
    "# _openkizuna/registry/connexions.md - registres des connexions DU PROJET (ids sp_project / op_id / MCP)",
    "# La config machine (racines, connexions transversales) vit dans $(Split-Path $Config -Leaf) a la racine du kit (WP-0017)."
  )
  Write-Host " Migration : le bloc wizard de l'ancien registre est remplace par la config a la racine du kit ($Config)."
  Write-Host "             Les reponses de cette installation le remplissent (les anciens choix sont re-proposes)."
}

function Have($cmd) { [bool](Get-Command $cmd -ErrorAction SilentlyContinue) }
function Ask([string]$q, [string]$d = "") {
  if ($d -ne "") { $a = Read-Host "$q [$d]" } else { $a = Read-Host $q }
  if ([string]::IsNullOrWhiteSpace($a)) { return $d } else { return $a }
}
# Yn : renvoie VRAI/FAUX. (Bug v1 : le resultat n'etait jamais lu par l'appelant
# -> repondre "non" n'empechait pas les questions de detail.)
# Le script est en francais : affiche (o/n) et accepte "o" (oui) ET "y" (yes) ;
# si rien n'est tape, c'est le defaut (ici "non") qui s'applique.
# $cur (optionnel, WP-0099) : l'etat courant est affiche ET devient le defaut
# (Entree = garder) - la meme regle que la preselection des racines (WP-0097).
function Yn([string]$d, [string]$q, [string]$cur = "") {
  $dd = $d
  $hint = ""
  if ($cur -ne "") {
    $dd = if ($cur -match '^[yYoO]') { "y" } else { "n" }
    $hint = " [$cur]"
  }
  $a = Read-Host "$q$hint (o/n)"
  if ([string]::IsNullOrWhiteSpace($a)) { $a = $dd }
  if ($a -match '^[yYoO]') { return $true } else { return $false }
}
# AskSecret : saisie masquee (Read-Host -AsSecureString) - pour les tokens.
function AskSecret([string]$q) {
  $s = Read-Host -Prompt $q -AsSecureString
  if ($null -eq $s -or $s.Length -eq 0) { return "" }
  $ptr = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($s)
  try { return [System.Runtime.InteropServices.Marshal]::PtrToStringBSTR($ptr) }
  finally { [System.Runtime.InteropServices.Marshal]::ZeroFreeBSTR($ptr) }
}
# Pick-Folder : selecteur de dossier natif Windows (WP-0097).
# Renvoie "" si indisponible (session non interactive, host sans WinForms)
# -> l'appelant retombe sur une saisie texte. Jamais de dependance dure.
function Pick-Folder([string]$init) {
  try {
    Add-Type -AssemblyName System.Windows.Forms -ErrorAction Stop
    $dlg = New-Object System.Windows.Forms.FolderBrowserDialog
    $dlg.Description = "Choisis une racine : le dossier qui CONTIENT tes projets"
    $dlg.ShowNewFolderButton = $true
    if ($init -ne "" -and (Test-Path $init)) { $dlg.SelectedPath = $init }
    if ($dlg.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) { return $dlg.SelectedPath }
    return ""
  } catch { return "" }
}
# --- Pagination du wizard (10/12) : ecran <= ~10 lignes, clear entre etapes ----
# Page-H : haut d'ecran (titre + position). Clear si terminal ; sinon bandeau (pipe/log).
# [Console]::Clear() (PAS $host.UI.RawUI.Clear, qui n'existe pas dans certains hosts
# -> MethodNotFound, bug 10/12) ; echec (host integre, ISE) = try/catch sans clear.
function Page-H([string]$title) {
  if (-not [Console]::IsOutputRedirected) {
    try { [Console]::Clear() | Out-Null } catch { }
  }
  Write-Host "================================================"
  Write-Host " $title"
  Write-Host "================================================"
}
# Step-Next : bas d'ecran, comme les questions multi-etape de l'agent.
# Entree = continuer (les defauts deja poses s'appliquent), A = tout revoir.
function Step-Next([string]$pos, [string]$last) {
  $t = if ($last) { " (derniere etape : la config sera ecrite)" } else { "" }
  $r = Read-Host " [$pos]$t  Entree = continuer, A = tout revoir"
  $r = ([string]$r).Trim().ToUpper()
  return ($r -eq "A")
}
# Set-Submit : confirmation finale de la config AVANT ecriture (z'ecrasement sans GO).
# Renvoie $true = ecriture autorisee (Entree/O/Y), $false = annule.
function Set-Submit([string]$file) {
  Write-Host " Recap de la config qui va etre ecrite dans :"
  Write-Host "   $file   (le bloc wizard est regenere ; le reste du fichier est conserve)"
  $r = ([string](Read-Host " Valider ? (Entree = oui)")).Trim()
  # Defaut = oui : seul "n" / "non" annule (parite bash).
  return (-not ($r -match '^(?i)(n|non)$'))
}

Write-Host "================================================"
Write-Host " SETUP - openkizuna"
Write-Host "================================================"
Write-Host " A relancer a tout moment : chaque valeur deja posee est re-proposee"
Write-Host " (Entree = conserver). Ce n'est PAS une installation a faire une seule fois."
Write-Host " OS       : $env:OS"
Write-Host " Kit      : $Root"
if (Have git) { Write-Host " git      : $(git --version)" }
if (Have node) { Write-Host " node     : $(node --version)" }
if (Have opencode) { Write-Host " opencode : $(opencode --version 2>$null | Select-Object -First 1)" }
else { Write-Host " opencode : NON detecte" }
Write-Host ""

# --- Reprise de la config existante (WP-0097) ----------------------------------
# Le wizard ne repart PAS de zero : il relit les racines deja configurees, les
# affiche, les preselectionne et ne les ecrase jamais sans ordre explicite ("0").
$existingEntries = @()
$cfgGenereLe = ""
# Valeurs courantes des connexions (WP-0099) : le wizard relit la config AVANT d'ecrire
# -> les valeurs courantes sont affichees et proposees comme defauts (Entree = conserver).
$opOui = $false; $opUrlCur = ""; $opTokenEnvCur = ""
$spOui = $false
$ghOui = $false; $ghRepoCur = ""
$glOui = $false; $glUrlCur = ""
if (Test-Path $Config) {
  $inWiz = $false
  foreach ($l in (Get-Content $Config -Encoding UTF8)) {
    if ($l -match 'wizard:start') { $inWiz = $true; continue }
    if ($l -match 'wizard:end') { $inWiz = $false; continue }
    if (-not $inWiz) { continue }
    if ($l -match '^\s*racines\s*=\s*(.+)$') { $existingEntries = @(Split-RootEntries $Matches[1]) }
    if ($l -match '^\s*genere_le\s*=\s*(.+)$') { $cfgGenereLe = $Matches[1].Trim() }
    # WP-0099 : les connexions que le wizard ecrit lui-meme (le reste du fichier n'est pas interprete)
    if ($l -match '^\s*openproject\s*=\s*oui\s*$') { $opOui = $true }
    if ($l -match '^\s*openproject_url\s*=\s*(.+)$') { $opUrlCur = $Matches[1].Trim() }
    if ($l -match '^\s*openproject_token_env\s*=\s*(.+)$') { $opTokenEnvCur = $Matches[1].Trim() }
    if ($l -match '^\s*superproductivity\s*=\s*oui\s*$') { $spOui = $true }
    if ($l -match '^\s*github_issue\s*=\s*oui\s*$') { $ghOui = $true }
    if ($l -match '^\s*github_repo\s*=\s*(.+)$') { $ghRepoCur = $Matches[1].Trim() }
    if ($l -match '^\s*gitlab_issue\s*=\s*oui\s*$') { $glOui = $true }
    if ($l -match '^\s*gitlab_url\s*=\s*(.+)$') { $glUrlCur = $Matches[1].Trim() }
  }
  Write-Host " Config    : $Config"
  if ($cfgGenereLe -ne "") { Write-Host "             deja configuree le $cfgGenereLe - les choix actuels sont repris a chaque etape." }
  # La liste des racines retenues est affichee SOUS le 1/3 (10/12) ;
  # celle des connexions SOUS le 3/3 : chaque etape montre ce qui est deja pose.
  # Connexions deja configurees (WP-0099) : l'etape 3/3 les re-propose avec leur valeur courante.
  $connCur = @()
  if ($opOui) {
    if ($opUrlCur -ne "" -and $opUrlCur -ne "https://<instance>") { $connCur += "OpenProject ($opUrlCur)" }
    else { $connCur += "OpenProject" }
  }
  if ($spOui) { $connCur += "SuperProductivity" }
  if ($ghOui) {
    if ($ghRepoCur -ne "" -and $ghRepoCur -ne "?") { $connCur += "GitHub Issue ($ghRepoCur)" }
    else { $connCur += "GitHub Issue" }
  }
  if ($glOui) {
    if ($glUrlCur -ne "") { $connCur += "GitLab Issue ($glUrlCur)" }
    else { $connCur += "GitLab Issue" }
  }
} else {
  Write-Host " Config    : $Config (nouvelle - premiere configuration)"
}
Write-Host ""

# --- 1/3 - Racines de projets (1..N dossiers) ---------------------------------
function Get-ProjectRoots {
  # Les racines deja configurees ne figurent plus parmi les candidats (10/12) :
  # elles sont affichees (et modifiables) dans le bloc "deja retenues" du 1/3.
  $knownSet = @{}
  foreach ($e in $existingEntries) { $knownSet[$e.Path.ToLower()] = $true }
  $parent = Split-Path $Root -Parent
  $candPaths = @()
  $candNotes = @()
  if ($parent) {
    # Candidats 1..3 : le dossier du kit + 2 niveaux au-dessus.
    # Cas frequent : le kit est clone DANS le dossier de projets
    # -> c'est le PARENT qu'il faut comme racine, pas les projets a cote.
    $up = $parent
    $depth = 0
    $upNotes = @("dossier du kit", "1 niveau au-dessus du kit", "2 niveaux au-dessus du kit")
    while ($depth -le 2) {
      if (-not $knownSet.ContainsKey($up.ToLower())) {
        $candPaths += $up
        $candNotes += $upNotes[$depth]
      }
      $upNext = Split-Path $up -Parent
      if (-not $upNext -or ($upNext -eq $up)) { break }
      $up = $upNext
      $depth++
    }
    # Candidats suivants : les dossiers a cote du kit (max 5, comme avant).
    $sibCount = 0
    $sibs = @(Get-ChildItem -Path $parent -Directory -Force -ErrorAction SilentlyContinue |
      Where-Object { $_.Name -notlike '.*' })
    foreach ($s in $sibs) {
      if ($sibCount -ge 5) { break }
      if (-not $knownSet.ContainsKey($s.FullName.ToLower())) {
        $candPaths += $s.FullName
        $candNotes += ""
        $sibCount++
      }
    }
  }
  $shown = [Math]::Min($candPaths.Count, 8)
  Page-H "SETUP - 1/3 : emplacement de tes espaces de travail (racines : 1 ou plusieurs dossiers)"
  $lines = @()
  $lines += " Une racine = un dossier qui CONTIENT des projets (1 projet = 1 sous-dossier)."
  $lines += " Ex. : 'code/github' est une racine ; 'code/github/mon-projet' est un projet dedans."
  $lines += " Rien n'est deplace : le kit s'en sert pour lister/creer des projets (scan, liste, new)."
  # 1) les racines DEJA configurees (elles ne figurent plus dans les candidats) :
  #    chaque ligne peut etre RETIREE, et "T" les retire toutes.
  if ($existingEntries.Count -gt 0) {
    $lines += " Deja retenu (config existante - a retirer si c'est plus d'actualite) :"
    $i = 0
    foreach ($e in $existingEntries) {
      $i++
      $suffix = ""
      if ($e.Note -ne "") { $suffix = " ($($e.Note))" }
      $lines += "   D$i) $($e.Path)$suffix   [retirer : D$i]"
    }
  } else {
    $lines += " Deja retenu : aucune (premiere configuration)"
  }
  $lines += ""
  if ($shown -gt 0) {
    $lines += " Ajouter des dossiers (candidats : les deja retenus ne figurent plus ici) :"
    for ($i = 0; $i -lt $shown; $i++) {
      $p = $candPaths[$i]
      $n = @(Get-ChildItem -Path $p -Directory -Force -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -notlike '.*' }).Count
      $tag = ""
      if (Test-Path (Join-Path $p "AGENT-projet.md")) { $tag = " (deja un kit PM2)" }
      $note = ""
      if ($candNotes[$i]) { $note = " ($($candNotes[$i]))" }
      $lines += "   $($i+1)) $p$note  [$n sous-dossiers$tag]"
    }
  } else {
    $lines += " (aucun candidat - saisis des chemins avec A)"
  }
  $lines += " Choix : 1,3 = ajouter les numeros  A = ajouter un chemin (selecteur de dossier)"
  $lines += "         D1 = retirer un deja retenu  T = tout retirer  V ou Entree = passer a l'etape suivante"
  # Le prompt de saisie doit etre sur sa propre ligne (avec -NoNewline il se collait a la ligne d aide - bug 01/11).
  Write-Host ($lines -join "`n")
  $sel = @()
  # Preselection = la config existante (WP-0097) : relancer le setup ne perd rien.
  foreach ($e in $existingEntries) { if ($sel -notcontains $e.Path) { $sel += $e.Path } }
  $defaultDir = ""
  if ($sel.Count -gt 0) { $defaultDir = $sel[0] }
  $selTxt = if ($sel.Count -gt 0) { $sel -join " ; " } else { "(vide)" }
  Write-Host "  Selection : $selTxt"
  while ($true) {
    $r = Read-Host "  Racines (ex : 1,3 / A / D1 / T / V)"
    if ($null -eq $r) { break }
    $r = ([string]$r).Trim()
    if ($r -eq "" -or $r -match '^(?i)v$') { break }
    if ($r -eq "0" -or $r -match '^(?i)t$') {
      $sel = @()
      Write-Host "   -> selection videe : la config passera a 'aucune' (aucun projet ne sera plus trouve)."
      Write-Host "  Selection : (vide)"
      continue
    }
    # Chemin colle directement (C:\..., /home/..., ~/...) : la ligne ENTIERE = 1 chemin
    # (donc un chemin avec espaces passe sans guillemets).
    if ($r -match '^[A-Za-z]:[\\/]' -or $r -match '^[\\/]' -or $r -match '^~') {
      $p = $r.Trim('"')
      if ($sel -notcontains $p) { $sel += $p }
      Write-Host "  Selection : $($sel -join ' ; ')"
      continue
    }
    $toks = @($r.Split([char[]]@(' ', ';', ','), [System.StringSplitOptions]::RemoveEmptyEntries))
    $k = 0
    while ($k -lt $toks.Count) {
      $t = $toks[$k].Trim()
      $k++
      if ($t -match '^\d+$') {
        $i = [int]$t - 1
        if ($i -ge 0 -and $i -lt $shown) {
          $p = $candPaths[$i]
          if ($sel -notcontains $p) { $sel += $p }
        } else {
          Write-Host "   '$t' hors liste (1..$shown) - ignore."
        }
        continue
      }
      if ($t -match '^(?i)a$') {
        $p = ""
        # "A <chemin>" sur la meme ligne (le bug "1, A" venait de l'absence de ce cas)
        if ($k -lt $toks.Count -and -not ($toks[$k] -match '^\d+$')) {
          $p = $toks[$k].Trim().Trim('"')
          $k++
        }
        if ($p -eq "") { $p = Pick-Folder $defaultDir }
        if ($p -eq "") {
          $p = ([string](Read-Host "  Chemin a ajouter (Entree pour annuler)")).Trim().Trim('"')
        }
        if ($p -ne "") {
          if ($sel -notcontains $p) { $sel += $p }
        } else {
          Write-Host "   (ajout annule)"
        }
        continue
      }
      # Dn : retirer une racine deja retenu (10/12 - le "tout retirer" est sous la liste).
      if ($t -match '^(?i)d(\d+)$') {
        $di = [int]$Matches[1] - 1
        if ($di -ge 0 -and $di -lt $existingEntries.Count) {
          $dp = $existingEntries[$di].Path
          if ($sel -contains $dp) {
            $sel = @($sel | Where-Object { $_ -ne $dp })
            Write-Host "   retire : $dp"
          } else {
            Write-Host "   '$dp' n'est pas dans la selection."
          }
        } else {
          Write-Host "   'D$($Matches[1])' hors liste deja retenue (D1..D$($existingEntries.Count)) - ignore."
        }
        continue
      }
      Write-Host "   '$t' non reconnu (numero, A, Dn, T ou V)."
    }
    $selTxt = if ($sel.Count -gt 0) { $sel -join " ; " } else { "(vide)" }
    Write-Host "  Selection : $selTxt"
  }
  if (-not (Step-Next "1/3 racines")) { }
  return $sel
}

$roots = @(Get-ProjectRoots)
# Racines deja configurees (WP-0097) : on ne re-deverse pas leur contenu a chaque relance.
$knownPaths = @{}
foreach ($e in $existingEntries) { $knownPaths[$e.Path.ToLower()] = $e }
$rootEntries = @()
foreach ($r0 in $roots) {
  $r = [string]$r0
  if ([string]::IsNullOrWhiteSpace($r)) { continue }
  $wasKnown = $knownPaths.ContainsKey($r.ToLower())
  if (-not (Test-Path $r -PathType Container)) {
    Write-Host " '$r' n'existe pas."
    if (Yn "n" "   Je le cree ?") {
      New-Item -ItemType Directory -Force -Path $r | Out-Null
      $rootEntries += "$r (cree, vide)"
    } else {
      $rootEntries += "$r (ABSENT - non cree)"
    }
    continue
  }
  $kids = @(Get-ChildItem -Path $r -Directory -Force -ErrorAction SilentlyContinue |
    Where-Object { $_.Name -notlike '.*' })
  if ($kids.Count -eq 0) { $rootEntries += "$r (vide)" }
  else {
    $rootEntries += "$r ($($kids.Count) sous-dossiers - deja rempli, rien ne sera deplace)"
    if ($wasKnown) {
      Write-Host "   '$r' : deja retenu (inchange)"
    } else {
      Write-Host "   Contenu de '$r' :"
      foreach ($k in $kids) { Write-Host "     - $($k.Name)" }
    }
  }
}
if ($rootEntries.Count -eq 0) {
  if ($existingEntries.Count -gt 0) {
    Write-Host " ATTENTION : la liste est videe -> la config passera a 'aucune' (les projets ne seront plus trouves)."
  } else {
    Write-Host " Aucune racine retenue : le setup continue sans (re-lance le script pour en definir)."
  }
}
Write-Host ""

# --- 2/3 - opencode (le marteau) ----------------------------------------------
Page-H "SETUP - 2/3 : opencode (le marteau)"
$opencodeStatut = "non installe"
if (Have opencode) {
  $opencodeStatut = "installe"
  Write-Host " opencode detecte."
} else {
  Write-Host " opencode non detecte."
  if (Yn "n" "2/3 - L'installer maintenant (npm install -g opencode-ai) ?") {
    if (Have npm) {
      npm install -g opencode-ai
      if ($LASTEXITCODE -eq 0) { $opencodeStatut = "installe (via npm)" } else { Write-Host " Echec de l'installation npm." }
    } else {
      Write-Host " Node.js requis avant d'installer opencode : https://nodejs.org"
    }
  }
}
if (-not (Step-Next "2/3 opencode")) { }

# --- 3/3 - Connexions / plugins ------------------------------------------------
# Regle dure : un "non" = pas de question de detail.
$opUrl = ""; $opTokenEnv = ""; $opStatut = "non"; $opTokenState = ""
$spStatut = "non"
$ghRepo = ""; $ghStatut = "non"
$glabUrl = ""; $glabStatut = "non"

Page-H "SETUP - 3/3 : connexions / plugins"
# Connexions deja configurees (WP-0099) : affichees SOUS le 3/3 (10/12), comme les
# racines sous le 1/3 : chaque etape montre ce qui est deja pose.
if ($connCur.Count -gt 0) {
  Write-Host " Deja retenu : $($connCur -join ' - ')"
} else {
  Write-Host " Deja retenu : aucune connexion (premiere configuration)"
}
if (Have op) { Write-Host " CLI OpenProject (op) detectee." }
# WP-0099 : l'etat courant est propose (defaut = conserver). Un "non" explicable reste
# possible (la bascule oui -> non retire les sous-cles du bloc wizard a l'ecriture).
# Les hints sont precalcules en variables simples (pas d'if imbrique dans la chaine).
$opCurHint = ""
if ($opOui) {
  $opCurHint = "oui"
  if ($opUrlCur -ne "" -and $opUrlCur -ne "https://<instance>") { $opCurHint = "oui - $opUrlCur" }
}
if (Yn "n" "3/3 - Connexion OpenProject ?" $opCurHint) {
  $opStatut = "oui"
  $opUrlDef = "https://<instance>"
  if ($opUrlCur -ne "" -and $opUrlCur -ne "https://<instance>") { $opUrlDef = $opUrlCur }
  $opUrl = Ask "   URL de l'instance (celle qui charge ta page d'accueil OpenProject)" $opUrlDef
  # Page "Mes jetons d'acces" ou on fabrique la cle API.
  $opKeyLink = "$($opUrl.TrimEnd('/'))/my/access_tokens"
  Write-Host "   -> fabriquer la cle API : $opKeyLink"
  $opTokenEnvDef = "OP_API_TOKEN"
  if ($opTokenEnvCur -ne "") { $opTokenEnvDef = $opTokenEnvCur }
  $opTokenEnv = Ask "   Variable d'env du token API" $opTokenEnvDef
  # Le token est une VALEUR DE CONFIG : il vit dans le .env dedie du kit (genere ici), jamais dans le repo.
  if ((Test-Path $EnvFile) -and (Select-String -Path $EnvFile -Pattern "^\s*${opTokenEnv}\s*=\s*\S" -Quiet)) {
    Write-Host "   Variable ${opTokenEnv} deja presente dans $(Split-Path $EnvFile -Leaf) - je la mets a jour si tu saisis une nouvelle cle."
  }
  if (Yn "n" "   Saisir la cle API maintenant ?") {
    $tok = AskSecret "   Cle API (masquee, Entree pour valider)"
    if ($tok -ne "") {
      Upsert-Env $EnvFile $opTokenEnv $tok
      $opTokenState = "saisie dans $(Split-Path $EnvFile -Leaf)"
      Write-Host "   -> token ecrit dans $(Split-Path $EnvFile -Leaf) (gitignored - jamais dans le repo)."
    } else {
      Upsert-Env $EnvFile $opTokenEnv ""
      $opTokenState = "placeholder vide dans $(Split-Path $EnvFile -Leaf) (a remplir)"
      Write-Host "   -> variable ${opTokenEnv}= laissee vide dans $(Split-Path $EnvFile -Leaf) : remplis-la plus tard."
    }
  } else {
    # Pas de saisie maintenant : on s'assure que la variable existe (placeholder) pour un remplissage plus tard.
    if (-not ((Test-Path $EnvFile) -and (Select-String -Path $EnvFile -Pattern "^\s*${opTokenEnv}\s*=" -Quiet))) {
      Upsert-Env $EnvFile $opTokenEnv ""
    }
    $opTokenState = "placeholder vide dans $(Split-Path $EnvFile -Leaf) (a remplir)"
    Write-Host "   -> a faire plus tard : coller la cle dans $(Split-Path $EnvFile -Leaf) (variable ${opTokenEnv})."
  }
}
$spCurHint = ""
if ($spOui) { $spCurHint = "oui" }
if (Yn "n" "   Connexion SuperProductivity (taches locales) ?" $spCurHint) { $spStatut = "oui" }
if (Have gh) { Write-Host " CLI GitHub (gh) detectee." }
$ghCurHint = ""
if ($ghOui) {
  $ghCurHint = "oui"
  if ($ghRepoCur -ne "" -and $ghRepoCur -ne "?") { $ghCurHint = "oui - $ghRepoCur" }
}
if (Yn "n" "   Connexion GitHub Issue ?" $ghCurHint) {
  $ghStatut = "oui"
  # Le repo courant de la config prime ; a defaut, il est derive du remote git d'ici.
  $ghDefault = ""
  try {
    $url = git -C $Root remote get-url origin 2>$null
    if ($url -match "github\.com[:/]([^/]+/[^/.]+)") { $ghDefault = $Matches[1] }
  } catch { }
  if ($ghRepoCur -ne "" -and $ghRepoCur -ne "?") { $ghDefault = $ghRepoCur }
  $ghRepo = Ask "   Repo (owner/name)" $ghDefault
}
if (Have glab) { Write-Host " CLI GitLab (glab) detectee." }
$glCurHint = ""
if ($glOui) {
  $glCurHint = "oui"
  if ($glUrlCur -ne "") { $glCurHint = "oui - $glUrlCur" }
}
if (Yn "n" "   Connexion GitLab Issue ?" $glCurHint) {
  $glabStatut = "oui"
  $glabUrlDef = "https://gitlab.com"
  if ($glUrlCur -ne "") { $glabUrlDef = $glUrlCur }
  $glabUrl = Ask "   URL de l'instance GitLab" $glabUrlDef
}

# --- Recapitulatif + submit ----------------------------------------------------
# La config est ecrite APRES confirmation (submit, 10/12) : le recap est affiche, le GO
# est demande, et seulement alors le bloc wizard est ecrit. "non" = annule (rien d'ecrit).
$rootsStr = ($rootEntries -join " ; ")
Write-Host ""
Write-Host "================================================"
Write-Host " Recap de la config (entree = valider, N = annuler sans ecrire)"
Write-Host "================================================"
if ($rootsStr -eq "") { Write-Host " Racines       : AUCUNE (les projets existants ne sont pas touches)" }
else { Write-Host " Racines       : $rootsStr" }
Write-Host " opencode      : $opencodeStatut"
if ($opStatut -eq "oui") { Write-Host " OpenProject   : $opStatut  (token : $opTokenState)" }
else { Write-Host " OpenProject   : $opStatut" }
Write-Host " Sprod         : $spStatut"
Write-Host " GitHub Issue  : $ghStatut"
Write-Host " GitLab Issue  : $glabStatut"
if (-not (Set-Submit $Config)) {
  Write-Host " ANNULE : rien n'a ete ecrit (config et .env inchanges)."
  exit 0
}

# --- Persistance : config machine a la racine du kit (idempotent) ----------------
# $rootsStr est deja pose dans le recap ci-dessus (join des rootEntries).

# Lignes conditionnelles (une connexion "oui" deployee en sous-cles)
$opLines = @("openproject = $opStatut")
if ($opStatut -eq "oui") {
  $opLines = @(
    "openproject = oui",
    "openproject_url = $opUrl",
    "openproject_token_env = $opTokenEnv",
    "openproject_token_file = $EnvFile"
  )
}
$ghLines = @("github_issue = $ghStatut")
if ($ghStatut -eq "oui") {
  $ghRepoVal = if ($ghRepo -ne "") { $ghRepo } else { "?" }
  $ghLines = @("github_issue = oui", "github_repo = $ghRepoVal")
}
$glLines = @("gitlab_issue = $glabStatut")
if ($glabStatut -eq "oui") { $glLines = @("gitlab_issue = oui", "gitlab_url = $glabUrl") }

# Header statique (explique les 3 noms possibles + meta_folder + env_file)
$cfgName = Split-Path $Config -Leaf
$cfgHeader = @(
  "# $cfgName - Config machine de l'espace openkizuna-projet (WP-0017)",
  "# Genere par le wizard de setup - le bloc wizard est regene a chaque re-lancement.",
  "# Fichier local a la MACHINE : chemins/instances de l'utilisateur (jamais de donnees entreprise).",
  "# Gitignored : ne part jamais sur la forge.",
  "#",
  "# 3 noms possibles (le wizard utilise le 1er trouve, defaut = le 1er) :",
  "#   .openkizuna.config      (defaut, cache)",
  "#   openkizuna.config       (visible)",
  "#   openkizuna.config.md    (lisible dans Obsidian)",
  "#",
  "# Les secrets (tokens) ne vivent PAS ici : ils vivent dans le fichier pointe par env_file.",
  "",
  "# Dossier de documentation du projet (defaut _openkizuna - 12/12, WP-0112)",
  "meta_folder = _openkizuna",
  "# Fichier des secrets (tokens, etc.)",
  "env_file = .openkizuna-projet.env",
  ""
)

$rootsLine = if ($rootsStr -ne "") { $rootsStr } else { "aucune" }
$wizardLines = @(
  "<!-- wizard:start (genere par install.win.ps1 / install.sh - ne pas editer) -->",
  "genere_le = $(Get-Date -Format yyyy-MM-dd_HH:mm)",
  "os = $env:OS",
  "racines = $rootsLine",
  "opencode = $opencodeStatut"
) + $opLines + @(
  "superproductivity = $spStatut"
) + $ghLines + $glLines + @(
  "<!-- wizard:end -->"
)

$utf8 = New-Object System.Text.UTF8Encoding($false)
if ((Test-Path $Config) -and (Select-String -Path $Config -Pattern "wizard:start" -Quiet)) {
  # Remplace uniquement le bloc wizard (conserve le header + tout contenu avant/apres)
  $lines = @(Get-Content $Config -Encoding UTF8)
  $out = @(); $inBlock = $false
  foreach ($l in $lines) {
    if ($l -match "wizard:start") { $out += $wizardLines; $inBlock = $true; continue }
    if ($l -match "wizard:end") { $inBlock = $false; continue }
    if (-not $inBlock) { $out += $l }
  }
  [System.IO.File]::WriteAllLines($Config, $out, $utf8)
} else {
  [System.IO.File]::WriteAllLines($Config, ($cfgHeader + $wizardLines), $utf8)
}

# --- Confirmation de fin -----------------------------------------------------------
Write-Host ""
Write-Host "================================================"
Write-Host " Setup termine : la config transversale est en place"
Write-Host "================================================"
Write-Host " Config        : $Config"
Write-Host " Secrets       : $EnvFile"
Write-Host ""
Write-Host " Menu natif (sans IA : rapide, gratuit) :  .\kizuna.win.ps1"
Write-Host "   -- Gerer les projets (depuis le kit ou les racines) --"
Write-Host "   scan                 tes projets existants : 3 buckets (assistes / pourraient / sans signal) + phase"
Write-Host "   liste                les projets (nom + phase + gate)"
Write-Host "   statut <projet>      ou en est un projet (phase + gate + avancement)"
Write-Host "   new <nom> [racine]   creer un projet (kit + _openkizuna neuf)"
Write-Host "   add <dossier>        ajouter le kit a un projet existant (jamais d'ecrasement)"
Write-Host "   -- Dans un projet (depuis le dossier du projet) --"
Write-Host "   statut               le statut du projet courant (sans argument)"
Write-Host "   update               resync le kit de CE projet (zero ecrasement)"
Write-Host "   remark <texte>       journal des remarques au vol (remontee au projet assistant)"
Write-Host "   commence <nom>       -> l'AGENT : ouvre opencode dans le projet"
Write-Host ""
if ($rootsStr -ne "") {
  Write-Host " Conseil : tu as des projets existants ? Commence par :  .\kizuna.win.ps1 scan"
  Write-Host " Puis, pour travailler sur un projet :  .\kizuna.win.ps1 commence <Nom>   (l'agent prend le relais)."
} else {
  Write-Host " Conseil : aucun projet scanne pour l'instant -> cree ton premier projet :"
  Write-Host "   .\kizuna.win.ps1 new <Nom>   (ou, dans l'agent : 'cree un projet <Nom>')"
  Write-Host " ...ou relance le setup pour definir des racines."
}