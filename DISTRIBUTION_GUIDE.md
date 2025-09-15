# TEAM Stock Tracker - Distribution Guide

## 🚀 Distribution Options

### Option 1: Simple ZIP Distribution (Easiest)
**Best for:** Small teams, internal distribution

1. **Build Release Version:**
   ```bash
   xcodebuild -project TEAMStockTracker.xcodeproj -scheme TEAMStockTracker -configuration Release clean build
   ```

2. **Create Distribution Package:**
   ```bash
   # Copy app to a distribution folder
   mkdir TEAMStockTracker_Distribution
   cp -R ~/Library/Developer/Xcode/DerivedData/TEAMStockTracker-*/Build/Products/Release/TEAMStockTracker.app TEAMStockTracker_Distribution/
   
   # Add instructions
   cp README.md TEAMStockTracker_Distribution/
   
   # Create ZIP
   zip -r TEAMStockTracker_v1.0.zip TEAMStockTracker_Distribution/
   ```

3. **Share:** Send ZIP file via email, Slack, shared drive

**Recipients need to:** Unzip, drag app to Applications folder, allow in Security & Privacy settings

---

### Option 2: Notarized Distribution (Professional)
**Best for:** Wider distribution, avoiding security warnings

1. **Get Apple Developer Account** ($99/year)
2. **Add Team ID to project**
3. **Build with proper code signing**
4. **Notarize with Apple**
5. **Distribute signed app**

**Benefits:** No security warnings, easier installation

---

### Option 3: Internal App Store (Enterprise)
**Best for:** Large organizations

- Use Apple Business Manager
- Internal distribution only
- Requires enterprise developer account

---

### Option 4: GitHub Releases (Open Source)
**Best for:** Public sharing, version control

1. **Create GitHub repository**
2. **Upload source code**
3. **Create releases with built apps**
4. **Include installation instructions**

---

## 📋 Pre-Distribution Checklist

### Required Steps:
- [ ] Test app on different macOS versions
- [ ] Create installation instructions
- [ ] Test installation process on clean machine
- [ ] Document system requirements

### Optional (but recommended):
- [ ] Add app icon
- [ ] Create installer script
- [ ] Add auto-updater
- [ ] Create user documentation

---

## 🛠 Quick Distribution Script

```bash
#!/bin/bash
# quick_distribute.sh

echo "Building TEAM Stock Tracker for distribution..."

# Clean build
xcodebuild -project TEAMStockTracker.xcodeproj -scheme TEAMStockTracker -configuration Release clean build

# Create distribution
mkdir -p Distribution
cp -R ~/Library/Developer/Xcode/DerivedData/TEAMStockTracker-*/Build/Products/Release/TEAMStockTracker.app Distribution/
cp README.md Distribution/
cp DISTRIBUTION_GUIDE.md Distribution/

# Create ZIP
zip -r "TEAMStockTracker_$(date +%Y%m%d).zip" Distribution/

echo "✅ Distribution package created: TEAMStockTracker_$(date +%Y%m%d).zip"
```

---

## 📱 Installation Instructions for Recipients

### For Recipients:
1. **Download** the ZIP file
2. **Unzip** the package
3. **Drag** TEAMStockTracker.app to Applications folder
4. **Right-click** app → "Open" (first time only)
5. **Allow** in System Preferences → Security & Privacy if prompted
6. **Look for chart icon** 📈 in menu bar

### System Requirements:
- macOS 14.0 or later
- Internet connection for stock data

---

## 🔧 Troubleshooting for Recipients

**"App is damaged":** Right-click app → Open, then click "Open" in security dialog

**"Developer cannot be verified":** System Preferences → Security & Privacy → Allow app

**No menu bar icon:** Check Activity Monitor, restart app

**No stock data:** Check internet connection, firewall settings