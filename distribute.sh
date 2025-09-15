#!/bin/bash

echo "🚀 Building TEAM Stock Tracker for distribution..."

# Build release version
echo "📦 Building release version..."
xcodebuild -project TEAMStockTracker.xcodeproj -scheme TEAMStockTracker -configuration Release clean build

if [ $? -ne 0 ]; then
    echo "❌ Build failed!"
    exit 1
fi

# Create distribution folder
DIST_FOLDER="TEAMStockTracker_Distribution_$(date +%Y%m%d_%H%M)"
echo "📁 Creating distribution folder: $DIST_FOLDER"
mkdir -p "$DIST_FOLDER"

# Copy app
echo "📱 Copying app..."
cp -R ~/Library/Developer/Xcode/DerivedData/TEAMStockTracker-*/Build/Products/Release/TEAMStockTracker.app "$DIST_FOLDER/"

# Copy documentation
echo "📄 Adding documentation..."
cp README.md "$DIST_FOLDER/"
cp DISTRIBUTION_GUIDE.md "$DIST_FOLDER/"

# Create simple installation instructions
cat > "$DIST_FOLDER/INSTALL.txt" << EOF
TEAM Stock Tracker - Installation Instructions
=============================================

1. Drag TEAMStockTracker.app to your Applications folder
2. Double-click the app to launch it
3. If you see a security warning, right-click the app and choose "Open"
4. Look for a chart icon (📈) in your menu bar
5. Click the icon to see TEAM stock price!

System Requirements:
- macOS 14.0 or later
- Internet connection

If you have issues, see DISTRIBUTION_GUIDE.md for troubleshooting.
EOF

# Create ZIP file
ZIP_NAME="TEAMStockTracker_$(date +%Y%m%d_%H%M).zip"
echo "🗜️  Creating ZIP package: $ZIP_NAME"
zip -r "$ZIP_NAME" "$DIST_FOLDER/"

# Cleanup
rm -rf "$DIST_FOLDER"

echo ""
echo "✅ Distribution package created successfully!"
echo "📦 File: $ZIP_NAME"
echo "📊 Size: $(du -h "$ZIP_NAME" | cut -f1)"
echo ""
echo "🎯 Ready to share with your peers!"
echo "💌 Recipients should unzip and drag the app to Applications folder"