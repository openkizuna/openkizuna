# configure.ps1 - SHIM ANCIEN NOM (compat zéro-breaking 16/12, WP-0123)
# L'entry-point Windows s'appelle maintenant configure.win.ps1 (le nom parle de sa famille d'OS).
# Ce shim delegue TOUT a l'entry-point actuel : les bundles anciens et les projets deployes
# qui appellent configure.ps1 continuent de fonctionner. La P2 (passage Unix) nommera les .sh.
# Pure ASCII (PowerShell 5.1 lit les .ps1 en ANSI sans BOM UTF-8).
param([Parameter(ValueFromRemainingArguments = $true)] $args)
$target = Join-Path $PSScriptRoot "configure.win.ps1"
if (-not (Test-Path $target)) { Write-Host "ERREUR : configure.win.ps1 introuvable a cote du shim (configure.ps1) - re-cloner le bundle."; exit 1 }
& $target @args
