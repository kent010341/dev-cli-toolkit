param(
    [switch]$Upper,
    [switch]$NoDash
)

$u = [guid]::NewGuid().ToString()

if ($Upper)  { $u = $u.ToUpper() }
if ($NoDash) { $u = $u -replace '-', '' }

$u | Set-Clipboard
$u
