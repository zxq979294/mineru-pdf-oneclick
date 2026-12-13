@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo ============================================================
echo   OpenPack-CN MinerU-OneClick - Windows Environment Checker
echo ============================================================
echo.

set "CUR_DIR=%~dp0"
echo [1/5] Checking install path: %CUR_DIR%
powershell -NoProfile -Command "$p = $env:CUR_DIR; if ($p -match '[^\x00-\x7F]' -or $p -match '\s') { Write-Host '  [FAIL] Path contains Chinese characters or spaces! Please move to D:\mineru-pack' -ForegroundColor Red; exit 1 } else { Write-Host '  [PASS] Pure ASCII path without spaces.' -ForegroundColor Green }"
echo.

echo [2/5] Checking Windows Developer Mode (prevents WinError 1313)...
reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock" /v AllowDevelopmentWithoutDevLicense 2>nul | find "0x1" >nul
if %errorlevel%==0 (
    echo   [PASS] Developer Mode is ENABLED ^(Symlink supported^).
) else (
    echo   [WARN] Developer Mode is OFF! MinerU model download may fail with OSError [WinError 1313].
    echo          Fix: Settings -^> Privacy ^& security -^> For developers -^> Turn ON Developer Mode, then reboot.
)
echo.

echo [3/5] Checking NVIDIA GPU / CUDA driver...
where nvidia-smi >nul 2>&1
if %errorlevel%==0 (
    for /f "tokens=*" %%i in ('nvidia-smi --query-gpu=name,memory.total,driver_version --format=csv,noheader') do (
        echo   [PASS] Detected GPU: %%i
    )
) else (
    echo   [INFO] No NVIDIA GPU detected ^(or driver missing^). Will fall back to CPU mode ^(16GB+ RAM recommended^).
)
echo.

echo [4/5] Checking Python interpreter ^(3.10 - 3.12 recommended^)...
if exist "%~dp0..\python_embed\python.exe" (
    for /f "tokens=*" %%v in ('"%~dp0..\python_embed\python.exe" --version 2^>^&1') do (
        echo   [PASS] Embedded Python found: %%v
    )
) else (
    where python >nul 2>&1
    if %errorlevel%==0 (
        for /f "tokens=*" %%v in ('python --version 2^>^&1') do (
            echo   [INFO] System Python found: %%v ^(Note: Python 3.13+ may fail building simsimd/rapidocr wheels; use 3.11^)
        )
    ) else (
        echo   [WARN] Neither python_embed\python.exe nor system python found. Please extract the full portable package.
    )
)
echo.

echo [5/5] Checking free disk space on current drive...
powershell -NoProfile -Command "$d = (Get-Item $env:CUR_DIR).PSDrive; $freeGB = [math]::Round($d.Free / 1GB, 2); if ($freeGB -lt 20) { Write-Host ('  [WARN] Free space: ' + $freeGB + ' GB (recommend >= 20 GB)') -ForegroundColor Yellow } else { Write-Host ('  [PASS] Free space: ' + $freeGB + ' GB') -ForegroundColor Green }"
echo.

echo ============================================================
echo   Check finished. Next step: run start_cn_mirror.bat
echo ============================================================
pause
