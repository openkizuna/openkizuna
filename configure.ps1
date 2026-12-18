# configure.ps1 - SHIM ANCIEN NOM (compat zéro-breaking 16/12, WP-0123)
# L'entry-point Windows s'appelle maintenant configure.win.ps1 (le nom parle de sa famille d'OS).
# Ce shim delegue TOUT a l'entry-point actuel : les bundles anciens et les projets deployes
# qui appellent configure.ps1 continuent de fonctionner. P2 tranchee 16/12 : pas de
# renommage des .sh (le .sh est deja Unix) + signpost cross-OS (ci-dessous).
# Pure ASCII (PowerShell 5.1 lit les .ps1 en ANSI sans BOM UTF-8).
param([Parameter(ValueFromRemainingArguments = $true)] $args)
# Signpost cross-OS (P2' 16/12, WP-0123) : .ps1 sur non-Windows (pwsh) -> renvoi vers
# l'entry-point Unix (ce n'est pas l'OS de ce script, on indique le bon).
if ($PSVersionTable.PSVersion.Major -ge 6 -and -not $IsWindows) {
  Write-Host "Non-Windows detected: use the Unix entry point - configure.sh"
  exit 1
}
$target = Join-Path $PSScriptRoot "configure.win.ps1"
if (-not (Test-Path $target)) { Write-Host "ERREUR : configure.win.ps1 introuvable a cote du shim (configure.ps1) - re-cloner le bundle."; exit 1 }
& $target @args
