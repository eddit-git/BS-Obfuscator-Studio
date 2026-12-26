# 1-Click GitHub Publisher for BS-Obfuscator-Studio Showcase
# Run after `gh auth login` (or with $env:GH_TOKEN set)

param(
    [string]$RepoName = "BS-Obfuscator-Studio",
    [string]$Description = "Commercial 24-Layer .NET & C# IL Code Obfuscator, Control Flow Flattening, 3-Gate ARX String Encryption, Anti-Tamper & Low-Entropy PE Shield by BADSECTOR.",
    [string]$Homepage = "https://badsector.cc"
)

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

$topics = @(
    "dotnet-obfuscator",
    "csharp-obfuscator",
    "net-protector",
    "dnlib",
    "il-obfuscation",
    "control-flow-flattening",
    "string-encryption",
    "anti-tamper",
    "anti-debug",
    "anti-dump",
    "reverse-engineering-protection",
    "dotnet-security",
    "csharp",
    "wpf",
    "windows-security",
    "pe-packer",
    "code-protection",
    "badsector"
)

Write-Host "[1/3] Creating public GitHub repository '$RepoName'..." -ForegroundColor Green
gh repo create $RepoName --public --description $Description --homepage $Homepage --source . --remote origin --push

Write-Host "[2/3] Applying 18 SEO repository topics..." -ForegroundColor Green
$owner = (gh api user --jq .login).Trim()
$payload = @{ names = $topics } | ConvertTo-Json -Compress
$payload | gh api -X PUT "repos/$owner/$RepoName/topics" -H "Accept: application/vnd.github+json" --input - | Out-Null

Write-Host "[3/3] Done! Repository live at: https://github.com/$owner/$RepoName" -ForegroundColor Cyan
