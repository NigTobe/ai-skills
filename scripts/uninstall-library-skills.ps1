$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot
$Target = Join-Path $HOME ".agents\skills"
$files = Get-ChildItem -Path $RepoRoot -Recurse -Filter "SKILL.md" -File | Where-Object { $_.FullName -notmatch "\\00-shared\\" }
foreach ($file in $files) {
  $dest = Join-Path $Target $file.Directory.Name
  if (Test-Path $dest) { Remove-Item -Recurse -Force $dest; Write-Host "Removed: $($file.Directory.Name)" }
}
