# TEAM Stock Tracker

A macOS menu bar application that displays the current Atlassian (TEAM) stock price in the status bar near the time.

## Features

- 📈 Real-time TEAM stock price display in the menu bar
- 🔄 Automatic updates every 30 seconds
- 🎨 Color-coded price changes (green for up, red for down)
- 📊 Percentage change display
- 🖱️ Click to refresh manually
- ℹ️ Tooltip with last update time
- 🚫 No dock icon (menu bar only app)
- 🚀 Launch at login option (auto-start with macOS)
- ⚙️ Built-in preferences with checkbox control

## Requirements

- macOS 14.0 or later
- Xcode 15.0 or later

## Installation

1. Open `TEAMStockTracker.xcodeproj` in Xcode
2. Build and run the project (⌘+R)
3. The app will appear in your menu bar with "TEAM: Loading..." initially
4. Grant network permissions if prompted

## Usage

- The current TEAM stock price will appear in your menu bar
- Green indicates the price is up from the last update
- Red indicates the price is down from the last update
- Click the menu bar item to access:
  - Refresh: Manually update the stock price
  - About: View app information
  - Quit: Close the application

## Data Source

The app uses Yahoo Finance API to fetch real-time stock data. No API key is required.

## Customization

You can modify the following in the code:

- **Update Interval**: Change the timer interval in `MenuBarController.swift` (currently 30 seconds)
- **Stock Symbol**: Modify the symbol in `StockService.swift` to track different stocks
- **Display Format**: Customize the price format and display in `updateStatusBarWithPrice` method

## Building from Source

```bash
# Clone or download the project
cd TEAMStockTracker

# Open in Xcode
open TEAMStockTracker.xcodeproj

# Build and run
# Press ⌘+R in Xcode
```

## Project Structure

```
TEAMStockTracker/
├── AppDelegate.swift          # Main app delegate
├── MenuBarController.swift    # Menu bar management and UI
├── StockService.swift         # Stock data fetching
├── Info.plist                # App configuration
└── TEAMStockTracker.entitlements  # App permissions
```

## Troubleshooting

**App doesn't show in menu bar:**
- Check that the app is running (look in Activity Monitor)
- Restart the app

**Stock price shows "Error":**
- Check your internet connection
- The Yahoo Finance API might be temporarily unavailable
- Click "Refresh" to try again

**Permission issues:**
- Make sure network access is allowed in System Preferences > Security & Privacy

## License

This project is open source and available under the MIT License.