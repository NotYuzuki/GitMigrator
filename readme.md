# GitHub Migration Scripts

This repository contains two PowerShell scripts to **migrate repositories** from a GitHub Enterprise account (e.g., Georgia Tech GitHub) to a personal GitHub account using the GitHub CLI (`gh`).  

- **Script 1:** Clone all repositories (personal + org) from your Gatech GitHub Enterprise account.  
- **Script 2:** Push each cloned repository to your personal GitHub as a private repository.

---

## Requirements

1. **PowerShell 7+** (Windows, macOS, or Linux)  
2. **Git CLI** installed and accessible in your PATH  
3. **GitHub CLI (`gh`)** installed and authenticated:
   - For Gatech GitHub Enterprise:
     ```powershell
     $env:GH_HOST = "github.gatech.edu"
     gh auth login --hostname github.gatech.edu
     ```
   - For personal GitHub account:
     ```powershell
     gh auth login
     ```
4. Optional: Personal Access Tokens are not required if you authenticate via `gh auth login`.

---

## Script Usage

### 1. Clone all Gatech GitHub repositories

**Script:** `script1_clone_gatech_repos.ps1`

```powershell
# Set the Gatech GitHub Enterprise host
$env:GH_HOST = "github.gatech.edu"

# Run the script
.\script1_clone_gatech_repos.ps1
```
### 2. Push cloned repositories to personal GitHub

**Script:** `script2_push_to_personal.ps1`

#### Update your personal GitHub username
$GithubUser = "YOUR_GITHUB_USERNAME"

```powershell
# Run the script
.\script2_push_to_personal.ps1
```
