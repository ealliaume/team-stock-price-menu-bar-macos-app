import SwiftUI

@main
struct TEAMStockTrackerApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        MenuBarExtra("TEAM: Loading...", systemImage: "chart.line.uptrend.xyaxis") {
            StockPriceView()
        }
        .menuBarExtraStyle(.window)
    }
}

class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationDidFinishLaunching(_ notification: Notification) {
        print("🎯 SwiftUI TEAM Stock Tracker launched successfully!")
        
        // Hide dock icon for menu bar only app
        NSApp.setActivationPolicy(.accessory)
    }
}