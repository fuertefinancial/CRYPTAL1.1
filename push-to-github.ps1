# Replace YOUR_USERNAME with your GitHub username
# Replace REPO_NAME with your repository name (e.g., cryptal-wallet)

$username = Read-Host "Enter your GitHub username"
$reponame = Read-Host "Enter your repository name (e.g., cryptal-wallet)"

Write-Host "`nAdding remote origin..." -ForegroundColor Yellow
git remote add origin "https://github.com/$username/$reponame.git"

Write-Host "Setting branch to main..." -ForegroundColor Yellow
git branch -M main

Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
git push -u origin main

Write-Host "`n✅ Successfully pushed to GitHub!" -ForegroundColor Green
Write-Host "Visit your repository at: https://github.com/$username/$reponame" -ForegroundColor Cyan
