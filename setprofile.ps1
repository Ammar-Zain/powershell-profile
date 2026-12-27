$profilePath = $PROFILE.CurrentUserCurrentHost
$profileDir = Split-Path -Path $profilePath -Parent
$sourcePath = Join-Path -Path $PSScriptRoot -ChildPath 'Microsoft.PowerShell_profile.ps1'

if (-not (Test-Path -Path $sourcePath -PathType Leaf)) {
    throw "Profile source file not found: $sourcePath"
}

if (-not (Test-Path -Path $profileDir)) {
    New-Item -Path $profileDir -ItemType Directory -Force | Out-Null
}

Copy-Item -Path $sourcePath -Destination $profilePath -Force

$customSourcePath = Join-Path -Path $PSScriptRoot -ChildPath 'CTTcustom.ps1'
$customPath = Join-Path -Path $profileDir -ChildPath 'CTTcustom.ps1'
if ((Test-Path -Path $customSourcePath -PathType Leaf) -and -not (Test-Path -Path $customPath)) {
    Copy-Item -Path $customSourcePath -Destination $customPath
}
