$ErrorActionPreference = "Stop"
$SourceDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$PluginName = "notebooklm-study-builder"
$TargetDir = Join-Path $HOME ".gemini\config\plugins\$PluginName"

Write-Host "Memasang plugin '$PluginName' ke Antigravity ($TargetDir)..." -ForegroundColor Cyan

if (Test-Path $TargetDir) {
    Remove-Item $TargetDir -Recurse -Force
}

New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null

Copy-Item (Join-Path $SourceDir "plugin.json") $TargetDir
Copy-Item (Join-Path $SourceDir "README.md") $TargetDir
Copy-Item (Join-Path $SourceDir "skills") (Join-Path $TargetDir "skills") -Recurse

Write-Host ""
Write-Host "[BERHASIL] Plugin '$PluginName' terpasang di Antigravity!" -ForegroundColor Green
Write-Host "Silakan restart Antigravity sekali agar skill 'notebooklm-study-builder' aktif di semua proyek." -ForegroundColor Cyan
