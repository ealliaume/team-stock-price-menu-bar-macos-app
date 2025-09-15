# Building a macOS Menu Bar Stock Tracker with AI: From Idea to Distribution

*How I built a real-time TEAM stock price tracker for the macOS menu bar using AI-assisted development*

---

## 🎯 The Goal

As an Atlassian employee, I wanted a quick way to check our stock price (TEAM) without opening a browser or switching apps. The solution? A macOS menu bar app that shows the current stock price right next to the time, with real-time updates and a beautiful interface.

**End Result:** A fully functional SwiftUI app that displays TEAM stock prices in the menu bar, complete with color-coded changes, automatic updates, and easy distribution to colleagues.

## 🚀 The Journey: AI-Assisted Development

What made this project special was using AI as a development partner. Here's how we approached it step by step:

### Step 1: Initial Requirements
**My Prompt:**
> "Create a mac app to show the current TEAM stock price in the top status bar near the time"

**AI Response:** The AI immediately understood the goal and started creating a complete Xcode project with:
- Menu bar integration
- Stock price fetching from Yahoo Finance API
- Real-time updates every 30 seconds
- Proper macOS app structure

### Step 2: Troubleshooting Visibility Issues
**The Challenge:** The app built successfully but nothing appeared in the menu bar.

**Debugging Prompts:**
> "I can't see the app"
> "there is no Debug>continue option available, but one called 'pause'"
> "nothing yellow and security settings doesn't list this app in Automation nor in Accessibility"

**AI's Systematic Approach:**
1. **Security Analysis:** Checked macOS permissions and privacy settings
2. **Configuration Debugging:** Examined Info.plist and entitlements
3. **Process Verification:** Used terminal commands to confirm the app was running
4. **Progressive Enhancement:** Added debug output and visibility tests

### Step 3: The Breakthrough - Switching to SwiftUI
**My Prompt:**
> "Try a completely different approach - Create a simple SwiftUI app instead of AppKit"

**Game Changer:** This was the turning point! The AI:
- Completely rewrote the app using modern SwiftUI
- Used `MenuBarExtra` API (more reliable than traditional AppKit)
- Created a beautiful, modern interface
- Solved all the visibility issues

### Step 4: Distribution Planning
**My Prompt:**
> "How can I distribute this app to my peers?"

**AI's Comprehensive Solution:**
- Created multiple distribution options (ZIP, GitHub, App Store)
- Built automated distribution scripts
- Provided installation instructions for recipients
- Added troubleshooting guides

## 🛠 Technical Architecture

### Final Tech Stack:
- **SwiftUI** with `MenuBarExtra` for menu bar integration
- **Combine** for reactive programming and API calls
- **Yahoo Finance API** for real-time stock data (no API key required)
- **Timer-based updates** every 30 seconds
- **URLSession** for network requests

### Key Files Created:
```
TEAMStockTracker/
├── TEAMStockTrackerApp.swift    # Main app entry point
├── StockPriceView.swift         # SwiftUI interface
├── StockPriceModel.swift        # Data model & API logic
├── Info.plist                   # App configuration
└── TEAMStockTracker.entitlements # Security permissions
```

### Code Highlights:

**SwiftUI Menu Bar Integration:**
```swift
@main
struct TEAMStockTrackerApp: App {
    var body: some Scene {
        MenuBarExtra("TEAM: Loading...", systemImage: "chart.line.uptrend.xyaxis") {
            StockPriceView()
        }
        .menuBarExtraStyle(.window)
    }
}
```

**Real-time Stock Price Fetching:**
```swift
func fetchStockPrice() {
    let urlString = "https://query1.finance.yahoo.com/v8/finance/chart/TEAM"
    
    URLSession.shared.dataTaskPublisher(for: URL(string: urlString)!)
        .map(\.data)
        .decode(type: YahooFinanceResponse.self, decoder: JSONDecoder())
        .receive(on: DispatchQueue.main)
        .sink(
            receiveCompletion: { completion in
                // Handle errors with fallback to mock data
            },
            receiveValue: { response in
                self.updateWithRealData(response)
            }
        )
        .store(in: &cancellables)
}
```

## 🧠 Effective AI Prompting Strategies

### What Worked Well:

1. **Start Simple, Iterate Complex**
   - Begin with basic requirements
   - Add complexity through follow-up prompts
   - Let AI suggest improvements

2. **Descriptive Problem Statements**
   - "I can't see the app" led to systematic debugging
   - "nothing yellow" helped AI understand visibility issues
   - Specific error messages got targeted solutions

3. **Request Alternatives When Stuck**
   - "Try a completely different approach" unlocked the SwiftUI solution
   - Don't be afraid to pivot approaches

4. **Ask for Complete Solutions**
   - "How can I distribute this app" got comprehensive distribution strategy
   - Request documentation, scripts, and user guides

### Prompting Tips:

**Good Prompts:**
- ✅ "Create a mac app to show the current TEAM stock price in the top status bar"
- ✅ "I can see a process in the terminal, but no INIT message"
- ✅ "Try a completely different approach - Create a simple SwiftUI app"
- ✅ "How can I distribute this app to my peers?"

**What Made Them Effective:**
- Clear, specific goals
- Include error symptoms and observations
- Request alternatives when stuck
- Ask for complete end-to-end solutions

## 🚧 Challenges & Solutions

### Challenge 1: App Visibility
**Problem:** App built but wasn't visible in menu bar
**Solution:** Systematic debugging revealed Info.plist configuration issues
**Key Learning:** AI helped debug step-by-step rather than guessing

### Challenge 2: AppKit Complexity
**Problem:** Traditional AppKit approach had multiple configuration pitfalls
**Solution:** Switching to modern SwiftUI with MenuBarExtra API
**Key Learning:** Sometimes starting over with modern approaches is better than debugging legacy code

### Challenge 3: Distribution Complexity
**Problem:** How to share with colleagues without App Store
**Solution:** AI provided multiple distribution strategies with automation
**Key Learning:** Ask for complete workflows, not just technical solutions

## 📊 Results & Features

### What the App Does:
- 📈 **Real-time TEAM stock price** in menu bar
- 🎨 **Color-coded changes** (green ↗️ up, red ↘️ down)  
- ⏰ **Auto-updates every 30 seconds**
- 🖱️ **Click for detailed view** with price history and controls
- 🔄 **Manual refresh button**
- 🚫 **No dock icon** (pure menu bar app)
- 📱 **Modern SwiftUI interface**
- 🚀 **Launch at login** - automatically starts with your Mac
- ⚙️ **Built-in preferences** with easy checkbox control

### Distribution Ready:
- 📦 **One-click distribution script**
- 📋 **Installation instructions**
- 🛠️ **Troubleshooting guides**
- 📖 **Complete documentation**

### Step 5: Adding Auto-Start Functionality
**My Prompt:**
> "update this project to start this app automatically when the mac start, add a preference checkbox to enable/disable this"

**AI's Enhancement:** The AI seamlessly added:
- SwiftUI preferences panel with checkbox
- Modern SMAppService integration for macOS 13+
- Fallback AppleScript approach for older versions
- Proper entitlements and permissions
- Persistent settings storage

## 🎓 Key Takeaways

### For AI-Assisted Development:

1. **AI as a Development Partner:** Don't just ask for code snippets - engage AI in the entire development process from architecture to distribution

2. **Iterative Problem Solving:** When stuck, describe what you observe rather than what you think the problem is

3. **Embrace Modern Approaches:** AI often suggests current best practices (like SwiftUI over AppKit)

4. **Think End-to-End:** Ask for complete solutions including documentation, distribution, and user experience

5. **Feature Evolution:** AI can seamlessly add complex features like auto-start with proper system integration

### For macOS Development:

1. **SwiftUI MenuBarExtra** is more reliable than traditional NSStatusItem approaches
2. **Yahoo Finance API** provides free stock data without API keys
3. **Proper entitlements** are crucial for menu bar apps
4. **Distribution planning** should start early in the development process

## 🚀 What's Next?

Potential enhancements for future versions:
- **Multiple stock symbols** (not just TEAM)
- **Price alerts** with notifications
- **Historical charts** in the popup
- **Portfolio tracking** for multiple holdings
- **Dark mode support**
- **Customizable update intervals**

## 📝 Conclusion

Building this TEAM stock tracker was a perfect example of AI-assisted development done right. By treating AI as a collaborative partner rather than just a code generator, we:

- ✅ Built a complete, production-ready macOS app
- ✅ Solved complex technical challenges systematically  
- ✅ Created comprehensive distribution solutions
- ✅ Learned modern macOS development best practices

The key was effective prompting: being specific about goals, descriptive about problems, and open to alternative approaches when initial solutions didn't work.

**Want to try it yourself?** The complete source code and distribution files are available, along with the exact prompts used throughout the development process.

---

*Time to build: ~2 hours of AI-assisted development*  
*Lines of code: ~200 lines of Swift*  
*Result: A fully functional, distributable macOS app*

**Ready to see your stock portfolio in your menu bar? Let's build something amazing together! 🚀**

---

### 📂 Resources

- **Source Code:** Complete Xcode project with all files
- **Distribution Guide:** Step-by-step sharing instructions  
- **Installation Script:** One-click setup for recipients
- **Prompting Guide:** Exact prompts used throughout development

*Have questions about AI-assisted development or want to build your own menu bar app? Feel free to reach out!*