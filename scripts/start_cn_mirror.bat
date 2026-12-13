@echo off
chcp 65001 >nul
setlocal

set "ROOT_DIR=%~dp0.."
set "PY_BIN=%ROOT_DIR%\python_embed\python.exe"
if not exist "%PY_BIN%" set "PY_BIN=python"

rem --- Domestic Mirror Acceleration (ModelScope + Aliyun PyPI + HF Mirror) ---
set "MINERU_MODEL_SOURCE=modelscope"
set "MODELSCOPE_CACHE=%ROOT_DIR%\models_cache"
set "HF_ENDPOINT=https://hf-mirror.com"
set "PIP_INDEX_URL=https://mirrors.aliyun.com/pypi/simple/"
set "PIP_TRUSTED_HOST=mirrors.aliyun.com"

if not exist "%ROOT_DIR%\models_cache" mkdir "%ROOT_DIR%\models_cache"
if not exist "%ROOT_DIR%\output" mkdir "%ROOT_DIR%\output"

echo ============================================================
echo   OpenPack-CN MinerU-OneClick - Domestic Mirror Launcher
echo ============================================================
echo   Python  : %PY_BIN%
echo   Mirror  : ModelScope ^(MODELSCOPE_CACHE=%MODELSCOPE_CACHE%^)
echo   Output  : %ROOT_DIR%\output
echo ============================================================
echo.

echo [Option 1] Drag and drop a PDF file into this window, then press Enter.
echo [Option 2] Or type "download" to fetch/update all MinerU models from ModelScope.
echo.
set /p "USER_INPUT=PDF path or command: "

if /I "%USER_INPUT%"=="download" (
    echo Downloading models via ModelScope...
    "%PY_BIN%" -m mineru.cli.models_download -s modelscope -m all
    pause
    exit /b %errorlevel%
)

set "CLEAN_PDF=%USER_INPUT:"=%"
if not exist "%CLEAN_PDF%" (
    echo [ERROR] File not found: %CLEAN_PDF%
    pause
    exit /b 1
)

echo Converting "%CLEAN_PDF%" to Markdown...
"%PY_BIN%" -m mineru.cli.client -p "%CLEAN_PDF%" -o "%ROOT_DIR%\output"
echo.
echo Done! Check folder: %ROOT_DIR%\output
pause
