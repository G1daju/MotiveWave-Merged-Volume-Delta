# Reconstruct the complete V1.8 source ZIP from the Base64 part files.
$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$Parts = Get-ChildItem (Join-Path $Root 'release-parts') -Filter 'part*.b64' | Sort-Object Name
if ($Parts.Count -ne 3) { throw "Expected 3 release parts; found $($Parts.Count)." }
$Base64 = ($Parts | ForEach-Object { (Get-Content $_.FullName -Raw).Trim() }) -join ''
$Bytes = [Convert]::FromBase64String($Base64)
$Output = Join-Path $Root 'MergedVolumeDeltaProfile_V1_8_Source_Public.zip'
[IO.File]::WriteAllBytes($Output, $Bytes)
$Hash = (Get-FileHash $Output -Algorithm SHA256).Hash.ToLowerInvariant()
$Expected = '18e1ed9476ba6a7fd6886d14b5f2c88bfa19c765fd259114f622156c6707c6e0'
if ($Hash -ne $Expected) { Remove-Item $Output; throw "SHA256 mismatch: $Hash" }
Write-Host "Restored and verified: $Output" -ForegroundColor Green
