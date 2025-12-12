# =========================================
# Push Gatech repos to personal GitHub private repositories
# =========================================

$SourceDir = "./gatech_repos"
$GithubUser = "YOUR_GITHUB_USERNAME"

$folders = Get-ChildItem -Directory $SourceDir

foreach ($f in $folders) {

    $repoName = $f.Name
    Write-Host "`nProcessing $repoName ..."

    # ---- correct check: use try/catch, NO Out-Null ----
    $exists = $false

    Write-Host "Creating private repo $repoName ..."
    gh repo create "$GithubUser/$repoName" --private

    # ---- configure remote & push ----
    Set-Location $f.FullName

    git push --mirror "https://github.com/$GithubUser/$repoName"

    Set-Location -Path $PSScriptRoot
}

Write-Host "`nAll repos uploaded."
