# Push Quran Web App to GitHub (saad1032/quran-web-app)
# Run once: right-click -> Run with PowerShell, or: .\push-to-github.ps1

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

$repoUrl = "https://github.com/saad1032/quran-web-app.git"

Write-Host "`n=== Quran Web App -> GitHub ===`n" -ForegroundColor Cyan

# Check if git is initialized
if (-not (Test-Path .git)) {
    Write-Host "Initializing new Git repository..." -ForegroundColor Yellow
    git init
}

# Create a clean gitignore so we don't upload unnecessary logs
if (-not (Test-Path .gitignore)) {
    Write-Host "Creating .gitignore..." -ForegroundColor Yellow
    @("*.log", ".DS_Store") | Out-File -FilePath .gitignore -Encoding utf8
}

Write-Host "Staging and committing files..." -ForegroundColor Yellow
git -c user.name="saad1032" -c user.email="saad1032@users.noreply.github.com" add .
git -c user.name="saad1032" -c user.email="saad1032@users.noreply.github.com" commit -m "Initial commit: Standalone Quran Web App with search and local JSON reader"

git branch -M main 2>$null

$remotes = git remote 2>$null
if ($remotes -notcontains "origin") {
    git remote add origin $repoUrl
} else {
    git remote set-url origin $repoUrl
}

Write-Host "`nPushing to $repoUrl ..." -ForegroundColor Cyan
Write-Host "(Sign in to GitHub if a browser/login window opens)`n" -ForegroundColor Yellow

git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host "`nSuccess! Repo: https://github.com/saad1032/quran-web-app`n" -ForegroundColor Green
    Write-Host "==========================================================" -ForegroundColor Green
    Write-Host "🚀 TO ACTIVATE GITHUB PAGES (FREE 24/7 ONLINE LINK):" -ForegroundColor White
    Write-Host "  1. Open your repo: https://github.com/saad1032/quran-web-app" -ForegroundColor White
    Write-Host "  2. Go to 'Settings' tab -> Click 'Pages' on the left menu" -ForegroundColor White
    Write-Host "  3. Under 'Build and deployment' -> Set Source to 'Deploy from a branch'" -ForegroundColor White
    Write-Host "  4. Select 'main' branch (and /root folder) -> Click 'Save'" -ForegroundColor White
    Write-Host "  5. Wait 1 minute! Your app will be live 24/7 at:" -ForegroundColor Cyan
    Write-Host "     https://saad1032.github.io/quran-web-app/`n" -ForegroundColor Cyan
    Write-Host "==========================================================" -ForegroundColor Green
} else {
    Write-Host "`nPush failed. Create the repo first:" -ForegroundColor Red
    Write-Host "  1. Open https://github.com/new" -ForegroundColor White
    Write-Host "  2. Repository name: quran-web-app" -ForegroundColor White
    Write-Host "  3. Leave empty (no README, no .gitignore) -> Create repository" -ForegroundColor White
    Write-Host "  4. Run this script again`n" -ForegroundColor White
}
