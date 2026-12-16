# kizuna.ps1 - LANCEUR MINCE (WP-0025)
# Le projet = la data (projet.md + le dossier kit _openkizuna/ : l'etat + les phases 01..05). L'outillage = le bundle
# (le repo assistant, pointe par la config). Ce script ne fait rien lui-meme :
# il localise le bundle et delgue TOUTES les commandes au moteur du bundle.
#   - config partagee :  <dossier-kit>/registry/connexions.md       (assistant_git, assistant_ref, meta_folder)
#   - config machine   :  <dossier-kit>/registry/connexions.local.md (assistant_local - ecrite par le bootstrap)
# Bundle introuvable -> le bootstrap est lance (pointer / chercher / installer).
$ErrorActionPreference = "Stop"
$proj = $PSScriptRoot

function Read-ConfLine([string]$file, [string]$key) {
  if (-not (Test-Path $file)) { return "" }
  foreach ($l in (Get-Content $file -Encoding UTF8)) {
    if ($l -match '^\s*' + [regex]::Escape($key) + '\s*:\s*(.+)$') { return $Matches[1].Trim() }
  }
  return ""
}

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
$ref = Read-ConfLine $shared "assistant_ref"
if ($ref -eq "") { $ref = "latest" }

function Resolve-Engine([string]$localFile) {
  $b = Read-ConfLine $localFile "assistant_local"
  if ([string]::IsNullOrWhiteSpace($b)) { return $null }
  if ($ref -ne "latest" -and (Test-Path (Join-Path $b "versions"))) { $b = Join-Path $b "versions/$ref" }
  # Moteur + marqueur : nouveau OU ancien nom (bundle ancien encore valide - zéro breaking 11/12 + .win.ps1 16/12).
  $eng = (Test-Path (Join-Path $b "kizuna.win.ps1")) -or (Test-Path (Join-Path $b "kizuna.ps1")) -or (Test-Path (Join-Path $b "assistant.ps1"))
  $mar = (Test-Path (Join-Path $b ".openkizuna.version")) -or (Test-Path (Join-Path $b ".assistant.version"))
  if ($eng -and $mar) { return $b }
  return $null
}

$bundle = Resolve-Engine $localf
if ($null -eq $bundle) {
  Write-Host ""
  Write-Host "L'assistant (bundle) n'est pas localise sur cette machine."
  Write-Host "  Config partagee : $shared"
  Write-Host "Lancement du bootstrap (pointer / chercher / installer)..."
  Write-Host ""
  $boot = Join-Path $proj "bootstrap.ps1"
  if (Test-Path $boot) { & $boot }
  $bundle = Resolve-Engine $localf
}
if ($null -eq $bundle) {
  Write-Host "Pas de bundle valide. Relancer :  .\bootstrap.ps1"
  return
}
# Le binaire moteur effectif : le nom neuf .win.ps1 (16/12) d'abord, sinon le shim ancien, sinon le legacy.
$engBin = "kizuna.win.ps1"
if (-not (Test-Path (Join-Path $bundle $engBin))) { $engBin = "kizuna.ps1" }
if (-not (Test-Path (Join-Path $bundle $engBin))) { $engBin = "assistant.ps1" }   # bundle ancien
& (Join-Path $bundle $engBin) @args
