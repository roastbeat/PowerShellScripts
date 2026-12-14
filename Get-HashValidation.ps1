# Execution: 
# powershell.exe ValidateHash.ps1 -Path "Path to file" -Algorithm "Algorithm" -ExpectedHash "Given hash"

# TODO:
# Add help page --> option --help     --> alias -h
# Add version   --> option --version  --> alias -v

<#
.SYNOPSIS
Takes a source path, and a source hash as arguments and checks if both are equal. 
The hash algorithm can be omitted, default is sha256.
.DESCRIPTION
Compares a calculated hash against a given hash from a specific source file.
.EXAMPLE
Get-HashValidation -SourcePath .\testdata.txt -SourceHash E9AD30A20E454886BACEF134984EEE79723C6A72D0780C26C961F8C5192CCCD6
.EXAMPLE
Get-HashValidation -SourcePath .\testdata.txt -Algorithm md5 -SourceHash 471CCBD33FDBA89B747CDB5063639FF0
#>



[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, HelpMessage = "Enter path to source file")]
    [String]$Path,  
    [Parameter(Mandatory = $false, HelpMessage = "Enter hash algorithm (default is sha256)")]
    [String]$Algorithm = 'SHA256',
    [Parameter(Mandatory = $true, HelpMessage = "Enter provided hash")]
    [String]$SourceHash 
)


# Font threepoint --> http://www.network-science.de/ascii/
function Title() {
    "
\  / _ |. _| _ _|_ _   |_| _  _|_ 
 \/ (_|||(_|(_| | (/_  | |(_|_\| |
                              v0.5
"
}

# Returns object type
$FileHash = Get-FileHash $Path -Algorithm $Algorithm

function Print() {
    Clear-Host
    Title
    Write-Host "Calculated hash: " 
    Write-Host $FileHash.Hash.ToLower()
    Write-Host ("  ------------  ")
    Write-Host "Source hash: " 
    Write-Host $SourceHash.ToLower()
}

if ($FileHash.Hash -eq $SourceHash) {
    Print
    Write-Host ("+------------+") -ForegroundColor DarkGreen
    Write-Host ("| File valid |") -ForegroundColor DarkGreen
    Write-Host ("+------------+") -ForegroundColor DarkGreen
}
else {
    Print
    Write-Host ("+---------------+") -ForegroundColor Red
    Write-Host ("| File corrupt! |") -ForegroundColor Red
    Write-Host ("+---------------+") -ForegroundColor Red
}