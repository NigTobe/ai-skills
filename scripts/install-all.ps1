$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot
$Target = Join-Path $HOME ".agents\skills"
New-Item -ItemType Directory -Force -Path $Target | Out-Null
$files = Get-ChildItem -Path $RepoRoot -Recurse -Filter "SKILL.md" -File | Where-Object { $_.FullName -notmatch "\\00-shared\\" }
foreach ($file in $files) {
  $name = $file.Directory.Name
  $dest = Join-Path $Target $name
  if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
  Copy-Item -Recurse -Force $file.Directory.FullName $dest
  Write-Host "Installed: $name"
}
Write-Host "Installed $($files.Count) skills to $Target"
Write-Host "Restart Codex or start a new thread if the picker has not refreshed."
