[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string] $Path
)

if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
    throw "File not found: $Path"
}

$file = Get-Item -LiteralPath $Path
$lineCount = 0
$preview = [System.Collections.Generic.List[string]]::new()
$reader = [System.IO.StreamReader]::new((Resolve-Path -LiteralPath $Path).Path, [System.Text.Encoding]::UTF8, $true)
try {
    while ($null -ne ($line = $reader.ReadLine())) {
        $lineCount++

        if ($lineCount -le 50) {
            $preview.Add(('{0,6}: {1}' -f $lineCount, $line))
        }
    }
}
finally {
    $reader.Dispose()
}

Write-Output "File: $($file.FullName)"
Write-Output "Size: $($file.Length) bytes"
Write-Output "Lines: $lineCount"
Write-Output ""
Write-Output "Preview (first $([Math]::Min(50, $lineCount)) lines):"
$preview