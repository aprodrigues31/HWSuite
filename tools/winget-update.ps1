<#
.SYNOPSIS
    Submits a new HWSuite version to the Windows Package Manager community repository (microsoft/winget-pkgs).

.DESCRIPTION
    Used by the Release workflow after each release, and by the "Winget (update)" workflow by hand.
    It first asks winget-pkgs whether aprodrigues31.HWSuite is already published:
      - not yet (the first submission is still in review): nothing to do, says so;
      - this version already there (or already submitted): nothing to do;
      - otherwise: "wingetcreate update" opens the pull request with the new installer URL.
    Every outcome is a workflow annotation, readable on the run page; the token is never printed.

    With -DryRun the manifests are only generated and shown: nothing is submitted.
#>
param(
    [Parameter(Mandatory)] [string] $Version,
    [Parameter(Mandatory)] [string] $Token,
    [switch] $DryRun
)

$ErrorActionPreference = 'Stop'
$package = 'aprodrigues31.HWSuite'
$api = 'https://api.github.com/repos/microsoft/winget-pkgs/contents/manifests/a/aprodrigues31/HWSuite'
$headers = @{ 'User-Agent' = 'HWSuite-release'; Authorization = "Bearer $Token" }

try {
    $published = (Invoke-RestMethod $api -Headers $headers) | Where-Object { $_.type -eq 'dir' } | ForEach-Object { $_.name }
} catch {
    if ($_.Exception.Response.StatusCode.value__ -eq 404) {
        Write-Output "::notice title=Winget::$package is not in winget yet (the first submission is still being reviewed). Version $Version will go in with the next update after it is merged."
        exit 0
    }
    throw
}

Write-Host "Published versions: $($published -join ', ')"
if (-not $DryRun -and $published -contains $Version) {
    Write-Output "::notice title=Winget::$package $Version is already in winget."
    exit 0
}

$url = "https://github.com/aprodrigues31/HWSuite/releases/download/v$Version/hwsuite-setup-$Version.exe"
# The Inno Setup installer is itself a 32-bit program, so wingetcreate detects x86 although HWSuite is x64:
# state the architecture and scope of the published manifest.
$installer = "$url|x64|user"
$notes = "https://github.com/aprodrigues31/HWSuite/releases/tag/v$Version"
$arguments = @('update', $package, '--version', $Version, '--urls', $installer, '--release-notes-url', $notes, '--token', $Token)
$arguments += if ($DryRun) { @('--out', 'winget-dry-run') } else { '--submit' }
Invoke-WebRequest https://aka.ms/wingetcreate/latest -OutFile wingetcreate.exe
$output = & .\wingetcreate.exe @arguments 2>&1 | Out-String
$code = $LASTEXITCODE
Write-Host $output
$lines = (($output -split "`r?`n" | Where-Object { $_.Trim() } | Select-Object -Last 12) -join ' | ').Replace($Token, '***')
if ($code -ne 0) {
    Write-Output "::error title=wingetcreate failed ($code)::$lines"
    exit 1
}

if ($DryRun) {
    $files = @(Get-ChildItem winget-dry-run -Recurse -Filter *.yaml)
    if (-not $files) {
        Write-Output "::error title=Winget dry run::No manifests were generated. $lines"
        exit 1
    }
    foreach ($file in $files) {
        Write-Host "--- $($file.Name)"
        Write-Host (Get-Content $file.FullName -Raw)
    }
    $summary = ($files | Select-String -Pattern 'PackageVersion|Architecture|Scope|InstallerUrl|InstallerSha256|ReleaseNotesUrl|PrivacyUrl|MinimumOSVersion' | ForEach-Object { $_.Line.Trim() } | Select-Object -Unique) -join ' | '
    Write-Output "::notice title=Winget dry run::$($files.Count) manifests generated for $Version, nothing submitted. $summary"
    exit 0
}

Write-Output "::notice title=Winget::$package $Version submitted. $lines"
