$RepoRoot = Get-Location
$Out = Join-Path $RepoRoot "dist"

Write-Host "Building GenVR Skills bundle (Pure Node.js) for ClawHub..." -ForegroundColor Cyan

# Clear and create dist folder
if (Test-Path $Out) {
    Remove-Item -Path $Out -Recurse -Force
}
New-Item -Path $Out -ItemType Directory
New-Item -Path (Join-Path $Out "bin") -ItemType Directory
New-Item -Path (Join-Path $Out ".claude-plugin") -ItemType Directory

# Copy bin
Copy-Item -Path (Join-Path $RepoRoot "bin\*") -Destination (Join-Path $Out "bin")

# Copy package essentials
Copy-Item -Path (Join-Path $RepoRoot "index.js") -Destination $Out
Copy-Item -Path (Join-Path $RepoRoot "LICENSE") -Destination $Out
Copy-Item -Path (Join-Path $RepoRoot "package.json") -Destination $Out
Copy-Item -Path (Join-Path $RepoRoot "README.md") -Destination $Out
Copy-Item -Path (Join-Path $RepoRoot "SKILL.md") -Destination $Out

# Copy plugin metadata
Copy-Item -Path (Join-Path $RepoRoot ".claude-plugin\*") -Destination (Join-Path $Out ".claude-plugin")

Write-Host "Built dist/ bundle at $Out" -ForegroundColor Green
Write-Host "This bundle is now 100% Python-free and works with zero dependencies." -ForegroundColor Yellow
