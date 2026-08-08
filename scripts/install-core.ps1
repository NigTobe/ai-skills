$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot
$Target = Join-Path $HOME ".agents\skills"
New-Item -ItemType Directory -Force -Path $Target | Out-Null
$Core = @("product-manager","technical-architect","project-planner","java-backend-engineer","flutter-architect","database-architect","api-architect","security-architect","test-engineer","release-manager","production-engineer","observability-engineer","ai-architect")
foreach ($name in $Core) {
  $file = Get-ChildItem -Path $RepoRoot -Recurse -Filter "SKILL.md" -File | Where-Object { $_.Directory.Name -eq $name } | Select-Object -First 1
  if (-not $file) { throw "Skill not found: $name" }
  $dest = Join-Path $Target $name
  if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
  Copy-Item -Recurse -Force $file.Directory.FullName $dest
  Write-Host "Installed: $name"
}
