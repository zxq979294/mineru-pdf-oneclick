param(
    [Parameter(Mandatory = $false)]
    [string]$FilePath,

    [Parameter(Mandatory = $false)]
    [string]$ExpectedHash
)

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "  OpenPack-CN SHA-256 Archive Integrity Verifier" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan

if (-not $FilePath) {
    $FilePath = Read-Host "Enter or drag the downloaded .7z/.zip archive path"
}
$FilePath = $FilePath.Trim('"')

if (-not (Test-Path -LiteralPath $FilePath)) {
    Write-Host "[ERROR] File not found: $FilePath" -ForegroundColor Red
    exit 1
}

Write-Host "Computing SHA-256 hash (large archives may take 15-45s)..."
$actual = (Get-FileHash -LiteralPath $FilePath -Algorithm SHA256).Hash.ToUpper()
Write-Host "Actual SHA-256  : $actual" -ForegroundColor Yellow

if (-not $ExpectedHash) {
    $ExpectedHash = Read-Host "Paste expected SHA-256 from README (leave blank to inspect only)"
}

if ($ExpectedHash) {
    $expectedClean = $ExpectedHash.Trim().ToUpper()
    if ($actual -eq $expectedClean) {
        Write-Host "[PASS] Integrity verified! File matches official release." -ForegroundColor Green
        exit 0
    } else {
        Write-Host "[FAIL] Hash mismatch! Archive may be corrupted or modified. Please re-download." -ForegroundColor Red
        exit 2
    }
}
