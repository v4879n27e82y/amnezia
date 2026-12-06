# Run from any shell: powershell -ExecutionPolicy Bypass -File .\update-configs.ps1
$source = 'C:\Users\sev3r\OneDrive\Desktop\amnezia'
$repo = Split-Path -Parent $MyInvocation.MyCommand.Path

if (-not (Test-Path -LiteralPath $source)) { throw "Source folder not found: $source" }

foreach ($dir in Get-ChildItem -LiteralPath $source -Directory) {
    $dst = Join-Path $repo $dir.Name
    New-Item -ItemType Directory -Force -Path $dst | Out-Null
    Get-ChildItem -LiteralPath $dst -Filter '*.conf' -File | Remove-Item -Force
    Copy-Item -LiteralPath (Join-Path $dir.FullName '*.conf') -Destination $dst -Force
}

Set-Location -LiteralPath $repo
git add -A
$message = 'Configs update ' + (Get-Date -Format 'yyyy-MM-dd')
git commit -m $message
git push
