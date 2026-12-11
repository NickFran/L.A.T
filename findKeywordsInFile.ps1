[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string] $Path,

    [Parameter(Mandatory = $true, Position = 1)]
    [ValidateNotNullOrEmpty()]
    [string[]] $Keywords
)

if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
    throw "File not found: $Path"
}

$Keywords = @($Keywords | Where-Object { -not [string]::IsNullOrWhiteSpace($_) })
if ($Keywords.Count -eq 0) {
    throw 'Provide at least one non-empty keyword.'
}

$matchesByKeyword = [ordered]@{}
foreach ($keyword in $Keywords) {
    $matchesByKeyword[$keyword] = [System.Collections.Generic.List[object]]::new()
}

$reader = [System.IO.StreamReader]::new((Resolve-Path -LiteralPath $Path).Path, [System.Text.Encoding]::UTF8, $true)
try {
    $lineNumber = 0
    while ($null -ne ($line = $reader.ReadLine())) {
        $lineNumber++

        foreach ($keyword in $Keywords) {
            if ($line.IndexOf($keyword, [System.StringComparison]::OrdinalIgnoreCase) -ge 0) {
                $matchesByKeyword[$keyword].Add([pscustomobject]@{
                    LineNumber = $lineNumber
                    Text       = $line
                })
            }
        }
    }
}
finally {
    $reader.Dispose()
}

foreach ($keyword in $Keywords) {
    Write-Output "Keyword: $keyword"

    if ($matchesByKeyword[$keyword].Count -eq 0) {
        Write-Output '  No matches found.'
        continue
    }

    foreach ($match in $matchesByKeyword[$keyword]) {
        Write-Output ('  {0,6}: {1}' -f $match.LineNumber, $match.Text)
    }

    Write-Output ''
}
