# Check the catalog: valid JSON, ISO URL reachable with the declared size, sha256 matches the distribution's checksum file.
# Usage: powershell -File catalog\check.ps1   (network needed, downloads no ISO)
$c = Get-Content "$PSScriptRoot\distributions.json" -Raw | ConvertFrom-Json
$bad = 0
foreach ($d in $c.distributions) {
    $name = Split-Path $d.url -Leaf
    $head = (curl.exe -sIL --max-time 30 $d.url) | Select-String 'Content-Length:\s*(\d+)' | Select-Object -Last 1
    $size = if ($head) { [int64]$head.Matches[0].Groups[1].Value } else { -1 }
    $sums = curl.exe -sL --max-time 30 $d.sha256_url
    $hit  = $sums | Select-String ("^" + $d.sha256 + "\s+\*?" + [regex]::Escape($name) + "\s*$")
    $ok = ($size -eq $d.size) -and $hit
    if (-not $ok) { $bad++ }
    "{0,-4} {1}  size_ok={2} sha256_ok={3}" -f $(if ($ok) {'OK'} else {'FAIL'}), $d.id, ($size -eq $d.size), [bool]$hit
}
exit $bad
