@echo off
REM Foxterrier Verband - Quick Start Script (Windows)
REM This script helps you get the Flutter Web app running quickly

echo 🐕 Foxterrier Verband - Quick Start
echo ====================================
echo.

REM Check if Flutter is installed
where flutter >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Flutter is not installed!
    echo 📥 Please install Flutter from: https://flutter.dev/docs/get-started/install
    pause
    exit /b 1
)

echo ✅ Flutter found!
flutter --version | findstr /C:"Flutter"
echo.

REM Check Flutter web support
echo 🔍 Checking Flutter web support...
flutter config --enable-web
echo ✅ Web support enabled!
echo.

REM Get dependencies
echo 📦 Installing dependencies...
flutter pub get
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Failed to install dependencies
    pause
    exit /b 1
)
echo ✅ Dependencies installed successfully!
echo.

REM Offer to run the app
echo 🚀 Ready to launch!
echo.
echo Choose an option:
echo   1) Run in Chrome (development mode with hot reload)
echo   2) Build for production
echo   3) Exit
echo.
set /p choice="Enter your choice (1-3): "

if "%choice%"=="1" (
    echo.
    echo 🌐 Launching in Chrome...
    echo 💡 Hot reload: Press 'r' in terminal
    echo 💡 Quit: Press 'q' in terminal
    echo.
    flutter run -d chrome
) else if "%choice%"=="2" (
    echo.
    echo 🏗️  Building for production...
    flutter build web --release --web-renderer canvaskit
    if %ERRORLEVEL% EQU 0 (
        echo.
        echo ✅ Build complete!
        echo 📁 Output location: build\web\
        echo.
        echo 🌐 To test the production build locally:
        echo    cd build\web
        echo    python -m http.server 8000
        echo    Then open: http://localhost:8000
    ) else (
        echo ❌ Build failed
        pause
        exit /b 1
    )
) else if "%choice%"=="3" (
    echo 👋 Goodbye!
    exit /b 0
) else (
    echo ❌ Invalid choice
    pause
    exit /b 1
)

pause
