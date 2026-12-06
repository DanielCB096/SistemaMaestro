# Firma el APK de Android con la llave estable de POSale (la misma en cada version).
# Uso: powershell -ExecutionPolicy Bypass -File scripts\android-firmar.ps1 -Apk dist\entrada.apk [-Salida dist\POSale-x.apk]
param(
    [Parameter(Mandatory = $true)][string]$Apk,
    [string]$Salida
)

$ErrorActionPreference = "Stop"
$Apk = (Resolve-Path $Apk).Path
if (-not $Salida) { $Salida = $Apk }
$Salida = [IO.Path]::GetFullPath($Salida)

$llaveDir = Join-Path $env:USERPROFILE ".posale\android"
$keystore = Join-Path $llaveDir "posale-release.jks"
$passFile = Join-Path $llaveDir "posale-release.pass"
if (-not (Test-Path $keystore) -or -not (Test-Path $passFile)) {
    throw "Falta la llave estable en $llaveDir. Recuperala del respaldo seguro; sin ella no se pueden publicar actualizaciones."
}
$pass = Get-Content $passFile -Raw

$buildTools = Get-ChildItem (Join-Path $env:LOCALAPPDATA "Android\Sdk\build-tools") -Directory |
    Sort-Object { [version]$_.Name } -Descending | Select-Object -First 1
$zipalign = Join-Path $buildTools.FullName "zipalign.exe"
$apksigner = Join-Path $buildTools.FullName "apksigner.bat"
if (-not (Test-Path $zipalign) -or -not (Test-Path $apksigner)) { throw "No encuentro zipalign/apksigner en $($buildTools.FullName)" }

$tmp = Join-Path $env:TEMP ("posale-firma-" + [guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $tmp | Out-Null
try {
    # Quita la firma anterior; si queda, apksigner rechaza el APK.
    $sinFirma = Join-Path $tmp "sin-firma.apk"
    Copy-Item $Apk $sinFirma
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $zip = [IO.Compression.ZipFile]::Open($sinFirma, "Update")
    $viejas = $zip.Entries | Where-Object { $_.FullName -like "META-INF/*" -and $_.FullName -match "\.(SF|RSA|DSA|EC|MF)$" }
    $viejas | ForEach-Object { $_.Delete() }
    $zip.Dispose()

    $alineado = Join-Path $tmp "alineado.apk"
    & $zipalign -p -f 4 $sinFirma $alineado
    if ($LASTEXITCODE -ne 0) { throw "zipalign fallo ($LASTEXITCODE)" }

    & $apksigner sign --ks $keystore --ks-key-alias posale --ks-pass "pass:$pass" --key-pass "pass:$pass" --out $Salida $alineado
    if ($LASTEXITCODE -ne 0) { throw "apksigner fallo ($LASTEXITCODE)" }

    $verify = & $apksigner verify --print-certs $Salida 2>&1
    if ($LASTEXITCODE -ne 0) { throw "La firma no verifica: $verify" }
    $huella = ($verify | Select-String "SHA-256 digest" | Select-Object -First 1) -replace ".*digest:\s*", ""
    Write-Output "Firmado: $Salida"
    Write-Output "Certificado SHA-256: $huella"
    Write-Output ("SHA-256 del APK: " + (Get-FileHash $Salida -Algorithm SHA256).Hash)
}
finally {
    Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
}
