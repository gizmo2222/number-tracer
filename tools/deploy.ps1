<#
.SYNOPSIS
Uploads index.html to metacrystal.com/number-tracer.html over SFTP, then checks the live page matches.

.DESCRIPTION
Uses the SSH login already set up for the metacrystal.com site (the metacrystal-dh host in
$HOME\.ssh\config), so this repo holds no deploy secret. The server's host keys are pinned in
.github\known_hosts. It deploys only a clean main that matches origin/main, so what is live is
always a pushed commit that passed CI. Exits 1 on any failure.

.PARAMETER HostAlias
The SSH host to upload to, as named in $HOME\.ssh\config. Default metacrystal-dh.

.PARAMETER RemotePath
Where the page goes, relative to the login's home folder. Default metacrystal.com/number-tracer.html.

.PARAMETER Url
The live address to check after the upload. Default https://metacrystal.com/number-tracer.html.

.PARAMETER WhatIf
Runs the checks and shows the upload without doing it.

.EXAMPLE
powershell -ExecutionPolicy Bypass -File tools\deploy.ps1 -WhatIf
#>
[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [string]$HostAlias = 'metacrystal-dh',
    [string]$RemotePath = 'metacrystal.com/number-tracer.html',
    [string]$Url = 'https://metacrystal.com/number-tracer.html'
)

function Stop-Deploy([string]$Why) {
    [Console]::Error.WriteLine("deploy: $Why")
    exit 1
}

$repo = (git rev-parse --show-toplevel 2>$null)
if (-not $repo) { Stop-Deploy 'not in a git repo' }
$repo = $repo.Trim()
$page = Join-Path $repo 'index.html'
$hosts = Join-Path $repo '.github/known_hosts'
if (-not (Test-Path $page)) { Stop-Deploy 'index.html is missing' }
if (-not (Test-Path $hosts)) { Stop-Deploy '.github/known_hosts is missing' }

$branch = (git -C $repo rev-parse --abbrev-ref HEAD).Trim()
if ($branch -ne 'main') { Stop-Deploy "on branch $branch; deploy only from main" }
if (git -C $repo status --porcelain) { Stop-Deploy 'the working tree has changes; commit or stash them' }
git -C $repo fetch --quiet origin main 2>$null
if ($LASTEXITCODE -ne 0) { Stop-Deploy 'cannot fetch origin main' }
$head = (git -C $repo rev-parse HEAD).Trim()
$remote = (git -C $repo rev-parse origin/main).Trim()
if ($head -ne $remote) { Stop-Deploy "main ($head) does not match origin/main ($remote); push or pull first" }

$batch = "put `"$page`" `"$RemotePath`""
if (-not $PSCmdlet.ShouldProcess("$HostAlias`:$RemotePath", "upload index.html ($($head.Substring(0, 7)))")) {
    Write-Output "would run: $batch"
    exit 0
}

$batchFile = [System.IO.Path]::GetTempFileName()
try {
    [System.IO.File]::WriteAllText($batchFile, $batch + "`n")
    & sftp -b $batchFile -o BatchMode=yes -o "UserKnownHostsFile=$hosts" -o StrictHostKeyChecking=yes $HostAlias
    if ($LASTEXITCODE -ne 0) { Stop-Deploy "sftp failed (exit $LASTEXITCODE)" }
} finally {
    Remove-Item $batchFile -Force -ErrorAction SilentlyContinue
}

$live = [System.IO.Path]::GetTempFileName()
try {
    # TLS 1.2 is not on by default in Windows PowerShell 5.1.
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    Invoke-WebRequest -Uri "$Url`?v=$head" -OutFile $live -UseBasicParsing -ErrorAction Stop
    $want = (Get-FileHash $page -Algorithm SHA256).Hash
    $got = (Get-FileHash $live -Algorithm SHA256).Hash
    if ($want -ne $got) { Stop-Deploy "the live page does not match index.html (live $got, local $want)" }
} finally {
    Remove-Item $live -Force -ErrorAction SilentlyContinue
}
Write-Output "deployed $($head.Substring(0, 7)) to $Url"
