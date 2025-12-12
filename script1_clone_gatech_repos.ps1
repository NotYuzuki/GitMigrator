# =========================================
# Clone ALL repos from Gatech GitHub Enterprise
# Requirement: $env:GH_HOST = "github.gatech.edu"
# =========================================

if (-not $env:GH_HOST) {
    Write-Host "Error: You must set GH_HOST first, e.g.:" -ForegroundColor Red
    Write-Host '$env:GH_HOST = "github.gatech.edu"'
    exit 1
}

$OutputDir = "./gatech_repos"
if (!(Test-Path $OutputDir)) {
    New-Item -ItemType Directory -Path $OutputDir | Out-Null
}

Write-Host "Using GH_HOST=$env:GH_HOST"
Write-Host "Fetching personal repos..."

# ---- fetch personal repos (supports --json) ----
$personal = gh repo list --limit 500 --json nameWithOwner | ConvertFrom-Json

# ---- fetch orgs (NO --json AVAILABLE) ----
Write-Host "Fetching org list..."
$orgRaw = gh org list --limit 200  # TEXT output only
$orgs = @()

foreach ($line in $orgRaw) {
    $org = $line.Trim()
    if ($org -ne "") {
        $orgs += $org
    }
}

Write-Host "Organizations detected: $($orgs -join ', ')"

# ---- fetch repos per org (this supports --json) ----
$orgRepos = @()
foreach ($org in $orgs) {
    Write-Host "Fetching repos for org $org ..."
    try {
        $repos = gh repo list $org --limit 500 --json nameWithOwner | ConvertFrom-Json
        $orgRepos += $repos
    } catch {
        Write-Host "Warning: cannot fetch repo list for org $org"
    }
}

# combine
$allRepos = $personal + $orgRepos
Write-Host "Total repos found: $($allRepos.Count)"

# ---- clone all ----
foreach ($repo in $allRepos) {
    $name = $repo.nameWithOwner
    $target = Join-Path $OutputDir ($name.Split("/")[-1])

    if (Test-Path $target) {
        Write-Host "Skipping existing $name"
    } else {
        Write-Host "Cloning $name ..."
        gh repo clone $name $target -- --bare
    }
}

Write-Host "`nAll done."
