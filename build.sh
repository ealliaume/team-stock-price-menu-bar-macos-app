#!/bin/bash

# TEAM Stock Tracker Build Script
# This script builds the macOS menu bar app

echo "🚀 Building TEAM Stock Tracker..."

# Check if Xcode is available
if ! command -v xcodebuild &> /dev/null; then
    echo "❌ Error: Xcode command line tools not found"
    echo "Please install Xcode from the App Store or run: xcode-select --install"
    exit 1
fi

# Build the project
echo "📦 Building project..."
xcodebuild -project TEAMStockTracker.xcodeproj -scheme TEAMStockTracker -configuration Release build

if [ $? -eq 0 ]; then
    echo "✅ Build successful!"
    echo "📱 You can now run the app from Xcode or find the built app in:"
    echo "   build/Release/TEAMStockTracker.app"
    echo ""
    echo "🎯 To run the app:"
    echo "   1. Open TEAMStockTracker.xcodeproj in Xcode"
    echo "   2. Press ⌘+R to build and run"
    echo "   3. Look for the TEAM stock price in your menu bar!"
else
    echo "❌ Build failed. Please check the errors above."
    exit 1
fi