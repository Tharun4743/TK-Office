@echo off
setlocal
cd /d "%~dp0"

where flutter >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Flutter SDK was not found in PATH.
    echo Please install Flutter and add its bin directory to PATH, then re-run this script.
    pause
    exit /b 1
)

if not exist ".dart_tool\package_config.json" (
    echo Installing Flutter dependencies...
    call flutter pub get
    if errorlevel 1 (
        echo [ERROR] flutter pub get failed.
        pause
        exit /b 1
    )
)

echo Launching TK Office...
call flutter run
if errorlevel 1 (
    echo [ERROR] flutter run failed. Ensure an Android device or emulator is connected.
    pause
    exit /b 1
)