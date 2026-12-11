[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string] $Path,

    [Parameter(Mandatory = $true, Position = 1)]
    [ValidateRange(1, [int]::MaxValue)]
    [int] $Start,

    [Parameter(Mandatory = $true, Position = 2)]
    [ValidateRange(1, [int]::MaxValue)]
    [int] $End
)

if ($End -lt $Start) {
    throw "End line ($End) must be greater than or equal to start line ($Start)."
}

if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
    throw "File not found: $Path"
}

$requestedLines = $End - $Start + 1
$estimatedSeconds = [Math]::Max(1, [Math]::Ceiling($requestedLines / 1000))
Write-Host "Requested $requestedLines lines; estimated output time: about $estimatedSeconds second(s)."
Write-Host "Starting to read lines $Start to $End from $Path..."
Write-Host "Wait for script to finish..."
Start-Sleep -Seconds 0.1
Write-Host ""

$lineNumber = 0
Get-Content -LiteralPath $Path -Encoding UTF8 | ForEach-Object {
    $lineNumber++
    if ($lineNumber -ge $Start -and $lineNumber -le $End) {
        '{0,6}: {1}' -f $lineNumber, $_
    }
}
