@echo off
setlocal
title VODKA - Series S (Keyboard + Mouse)
set "VODKA_ROOT=%~dp0"
if "%VODKA_ROOT:~-1%"=="\" set "VODKA_ROOT=%VODKA_ROOT:~0,-1%"

if not exist "%VODKA_ROOT%\game-dir.txt" (
    echo ERROR: game-dir.txt not found!
    echo Please run 1-Select-Game-Folder.bat first to choose your game folder.
    pause
    exit /b 1
)

rem game-dir.txt is UTF-8 (written by 1-Select-Game-Folder.bat): read it with code page 65001, then restore.
set "VODKA_OLD_CP="
for /f "tokens=2 delims=:." %%c in ('chcp') do set /a "VODKA_OLD_CP=%%c"
chcp 65001 >nul
set /p "VODKA_GAME_DIR="<"%VODKA_ROOT%\game-dir.txt"
if defined VODKA_OLD_CP chcp %VODKA_OLD_CP% >nul
set "VODKA_GAME_DIR=%VODKA_GAME_DIR:"=%"
if "%VODKA_GAME_DIR:~-1%"=="\" set "VODKA_GAME_DIR=%VODKA_GAME_DIR:~0,-1%"
set "VODKA_GAME_EXE=%VODKA_GAME_DIR%\game_scarlett_master.exe"

if not exist "%VODKA_GAME_EXE%" (
    echo ERROR: game_scarlett_master.exe not found at:
    echo   %VODKA_GAME_EXE%
    echo Please re-run 1-Select-Game-Folder.bat and pick the correct folder.
    pause
    exit /b 1
)

if not exist "%VODKA_ROOT%\cache" mkdir "%VODKA_ROOT%\cache"
if not exist "%VODKA_ROOT%\data" mkdir "%VODKA_ROOT%\data"
if not exist "%VODKA_ROOT%\logs" mkdir "%VODKA_ROOT%\logs"
if not exist "%VODKA_ROOT%\mods" mkdir "%VODKA_ROOT%\mods"

set "VODKA_CACHE_DIR=%VODKA_ROOT%\cache"
set "VODKA_DATA_DIR=%VODKA_ROOT%\data"
set "VODKA_DLSS_PATH=%VODKA_ROOT%\bin\dlss"
set "VODKA_FSR_PATH=%VODKA_ROOT%\bin\fsr"
set "VODKA_SHADER_REPLACE=%VODKA_ROOT%\bin\shader-replace"
set "VODKA_CONTROLS=mnk"
set "VODKA_CONTROLS_INI=%VODKA_ROOT%\controls.ini"
set "VODKA_PROMPTS=keys"
set "VODKA_MOUSE_CAMERA=direct"
set "VODKA_KEYBOARD_DRIVING=1"
set "VODKA_VEHICLE_AUTO_CENTER=0"
set "VODKA_DISPLAY_MODE=borderless"
set "VODKA_PRELOAD_THREADS=high"

echo Starting VODKA (Series S, Keyboard + Mouse)...
echo Game:     %VODKA_GAME_DIR%
echo Mode:     Keyboard + Mouse (PC key prompts, direct 1:1 mouse, keyboard driving)
echo Data:     %VODKA_DATA_DIR%
echo Cache:    %VODKA_CACHE_DIR%
echo In-game:  F10 = Settings, F9 = Overlay, F7 = 1st-Person, Alt+Enter = Fullscreen
echo.

pushd "%VODKA_ROOT%"
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$log = Join-Path (Join-Path $env:VODKA_ROOT 'logs') ('vodka-seriess-kbm-{0:yyyyMMdd-HHmmss}.log' -f (Get-Date)); Write-Host ('Log: ' + $log); & (Join-Path $env:VODKA_ROOT 'bin\vodka.exe') run $env:VODKA_GAME_EXE --console series-s --execute 2>&1 | Tee-Object -LiteralPath $log; exit $LASTEXITCODE"
set "RC=%ERRORLEVEL%"
popd
if not "%RC%"=="0" (
    echo.
    echo VODKA ended with code %RC%. Bundling the logs for a bug report:
    "%VODKA_ROOT%\bin\vodka.exe" zip-logs
    echo Attach the zip named above to your report. Review it for personal information first.
    pause
)
exit /b %RC%