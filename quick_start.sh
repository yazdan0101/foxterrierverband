#!/bin/bash

# Foxterrier Verband - Quick Start Script
# This script helps you get the Flutter Web app running quickly

echo "🐕 Foxterrier Verband - Quick Start"
echo "===================================="
echo ""

# Check if Flutter is installed
if ! command -v flutter &> /dev/null
then
    echo "❌ Flutter is not installed!"
    echo "📥 Please install Flutter from: https://flutter.dev/docs/get-started/install"
    exit 1
fi

echo "✅ Flutter found: $(flutter --version | head -n 1)"
echo ""

# Check Flutter web support
echo "🔍 Checking Flutter web support..."
if ! flutter devices | grep -q "chrome"; then
    echo "⚙️  Enabling Flutter web support..."
    flutter config --enable-web
    echo "✅ Web support enabled!"
else
    echo "✅ Web support already enabled!"
fi
echo ""

# Get dependencies
echo "📦 Installing dependencies..."
flutter pub get
if [ $? -eq 0 ]; then
    echo "✅ Dependencies installed successfully!"
else
    echo "❌ Failed to install dependencies"
    exit 1
fi
echo ""

# Offer to run the app
echo "🚀 Ready to launch!"
echo ""
echo "Choose an option:"
echo "  1) Run in Chrome (development mode with hot reload)"
echo "  2) Build for production"
echo "  3) Exit"
echo ""
read -p "Enter your choice (1-3): " choice

case $choice in
    1)
        echo ""
        echo "🌐 Launching in Chrome..."
        echo "💡 Hot reload: Press 'r' in terminal"
        echo "💡 Quit: Press 'q' in terminal"
        echo ""
        flutter run -d chrome
        ;;
    2)
        echo ""
        echo "🏗️  Building for production..."
        flutter build web --release --web-renderer canvaskit
        if [ $? -eq 0 ]; then
            echo ""
            echo "✅ Build complete!"
            echo "📁 Output location: build/web/"
            echo ""
            echo "🌐 To test the production build locally:"
            echo "   cd build/web"
            echo "   python3 -m http.server 8000"
            echo "   Then open: http://localhost:8000"
        else
            echo "❌ Build failed"
            exit 1
        fi
        ;;
    3)
        echo "👋 Goodbye!"
        exit 0
        ;;
    *)
        echo "❌ Invalid choice"
        exit 1
        ;;
esac
