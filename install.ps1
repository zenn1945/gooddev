# GoodDev one-line installer for Windows PowerShell (no git clone required)
# Usage:
#   irm https://raw.githubusercontent.com/zenn1945/gooddev/main/install.ps1 | iex

$ErrorActionPreference = 'Stop'

$RepoUser = if ($env:GOODDEV_REPO_USER) { $env:GOODDEV_REPO_USER } else { 'zenn1945' }
$RepoName = if ($env:GOODDEV_REPO_NAME) { $env:GOODDEV_REPO_NAME } else { 'gooddev' }
$Branch   = if ($env:GOODDEV_BRANCH)    { $env:GOODDEV_BRANCH }    else { 'main' }
$BaseUrl  = "https://raw.githubusercontent.com/$RepoUser/$RepoName/$Branch"
$HomeDir  = $HOME

$Candidates = @(
    @{ Name = 'Antigravity'; Detect = @("$HomeDir\.gemini\config", "$HomeDir\.gemini\antigravity"); Src = 'SKILL.md';                        Target = "$HomeDir\.gemini\config\skills\gooddev\SKILL.md" },
    @{ Name = 'Claude Code'; Detect = @("$HomeDir\.claude");                                        Src = 'commands/claude-code/gooddev.md'; Target = "$HomeDir\.claude\commands\gooddev.md" },
    @{ Name = 'OpenCode';    Detect = @("$HomeDir\.config\opencode", "$HomeDir\.opencode");         Src = 'commands/opencode/gooddev.md';    Target = "$HomeDir\.config\opencode\commands\gooddev.md" },
    @{ Name = 'Cursor';      Detect = @("$HomeDir\.cursor");                                        Src = 'SKILL.md';                        Target = "$HomeDir\.cursor\rules\gooddev.md" },
    @{ Name = 'Windsurf';    Detect = @("$HomeDir\.codeium\windsurf", "$HomeDir\.windsurf");        Src = 'SKILL.md';                        Target = "$HomeDir\.codeium\windsurf\memories\gooddev.md" },
    @{ Name = 'Codex CLI';   Detect = @("$HomeDir\.codex");                                         Src = 'commands/claude-code/gooddev.md'; Target = "$HomeDir\.codex\prompts\gooddev.md" }
)

$Detected = @()
foreach ($a in $Candidates) {
    $found = $false
    foreach ($d in $a.Detect) {
        if (Test-Path $d) { $found = $true; break }
    }
    if ($found) { $Detected += $a }
}

if ($Detected.Count -eq 0) {
    Write-Host 'Tidak ada coding agent populer yang terdeteksi di PC ini.' -ForegroundColor Yellow
    Write-Host 'Lihat README.md untuk panduan instalasi manual.'
    return
}

$Cursor = 0
$Selected = @()
for ($i = 0; $i -lt $Detected.Count; $i++) {
    $Selected += ($i -eq 0)
}

function Render-Menu {
    Clear-Host
    Write-Host 'GoodDev Installer (Windows PowerShell)' -ForegroundColor Cyan
    Write-Host 'Panah Atas/Bawah: geser | Spasi: pilih | Enter: install | Q: batal'
    Write-Host ''
    for ($i = 0; $i -lt $Detected.Count; $i++) {
        $ptr = if ($i -eq $Cursor) { '>' } else { ' ' }
        $chk = if ($Selected[$i]) { '[x]' } else { '[ ]' }
        Write-Host "  $ptr $chk $($Detected[$i].Name)"
    }
    Write-Host ''
}

Render-Menu
while ($true) {
    $key = [System.Console]::ReadKey($true)
    switch ($key.Key) {
        'UpArrow' {
            $Cursor = ($Cursor - 1 + $Detected.Count) % $Detected.Count
            Render-Menu
        }
        'DownArrow' {
            $Cursor = ($Cursor + 1) % $Detected.Count
            Render-Menu
        }
        'Spacebar' {
            $Selected[$Cursor] = -not $Selected[$Cursor]
            Render-Menu
        }
        'Enter' {
            Write-Host ''
            $count = 0
            for ($i = 0; $i -lt $Detected.Count; $i++) {
                if ($Selected[$i]) {
                    $agent = $Detected[$i]
                    $dir = Split-Path -Parent $agent.Target
                    if (-not (Test-Path $dir)) {
                        New-Item -ItemType Directory -Force -Path $dir | Out-Null
                    }
                    $url = "$BaseUrl/$($agent.Src)"
                    Invoke-WebRequest -Uri $url -OutFile $agent.Target -UseBasicParsing
                    Write-Host "[OK] $($agent.Name) -> $($agent.Target)" -ForegroundColor Green
                    $count++
                }
            }
            if ($count -eq 0) {
                Write-Host 'Tidak ada agent yang dipilih. Tidak ada file yang dipasang.' -ForegroundColor Yellow
            } else {
                Write-Host ''
                Write-Host 'Selesai! Ketik /gooddev <ide kamu> di coding agent yang sudah terpasang.' -ForegroundColor Cyan
            }
            return
        }
        'Q' {
            Write-Host "`nInstalasi dibatalkan."
            return
        }
    }
}
