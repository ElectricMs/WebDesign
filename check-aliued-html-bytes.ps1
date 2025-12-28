$ErrorActionPreference = 'Stop'

Set-Location -LiteralPath (Split-Path -Parent $MyInvocation.MyCommand.Path)

$p = Join-Path (Get-Location) 'aliued.html'
$bytes = [System.IO.File]::ReadAllBytes($p)

$head = $bytes[0..63] | ForEach-Object { $_.ToString('X2') }
'first64: ' + ($head -join ' ')

# Count UTF-8 BOM occurrences (EF BB BF) in the whole file
$bom = @(0xEF,0xBB,0xBF)
$bomCount = 0
for ($i=0; $i -le $bytes.Length - 3; $i++) {
  if ($bytes[$i] -eq $bom[0] -and $bytes[$i+1] -eq $bom[1] -and $bytes[$i+2] -eq $bom[2]) {
    $bomCount++
  }
}
'bomCount: ' + $bomCount

# Dump a small window around the first occurrence of "/title>"
$needle = [System.Text.Encoding]::ASCII.GetBytes('/title>')
$idx = -1
for ($i=0; $i -le $bytes.Length - $needle.Length; $i++) {
  $ok = $true
  for ($j=0; $j -lt $needle.Length; $j++) {
    if ($bytes[$i + $j] -ne $needle[$j]) { $ok = $false; break }
  }
  if ($ok) { $idx = $i; break }
}

if ($idx -ge 0) {
  $start = [Math]::Max(0, $idx - 24)
  $end = [Math]::Min($bytes.Length - 1, $idx + 24)
  $win = $bytes[$start..$end] | ForEach-Object { $_.ToString('X2') }
  "titleWindowHex($start..$end): " + ($win -join ' ')
} else {
  'No /title> found'
}


