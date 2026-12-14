$ErrorActionPreference = "Stop"
$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$git = Join-Path $env:TEMP "git-portable\bin\git.exe"

Set-Location $projectRoot

Write-Host "WanderWave auto-sync started."
Write-Host "Saving a project file will commit and push it to GitHub automatically."

while ($true) {
    Start-Sleep -Seconds 3

    try {
        $status = & $git status --porcelain
        if (-not $status) {
            continue
        }

        & $git add --all
        $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
        & $git commit -m "Auto-update website - $timestamp"
        & $git push origin main
        Write-Host "[$timestamp] Website changes pushed to GitHub. Netlify deployment started."
    }
    catch {
        Write-Host "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] Auto-sync failed: $($_.Exception.Message)"
    }
}
