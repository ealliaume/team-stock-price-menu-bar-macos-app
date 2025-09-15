import SwiftUI
import ServiceManagement

struct PreferencesView: View {
    @StateObject private var launchAtLogin = LaunchAtLoginManager()
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Preferences")
                .font(.headline)
                .foregroundColor(.secondary)
            
            HStack {
                Toggle("Launch at login", isOn: $launchAtLogin.isEnabled)
                    .toggleStyle(CheckboxToggleStyle())
                    .onChange(of: launchAtLogin.isEnabled) { newValue in
                        launchAtLogin.setLaunchAtLogin(enabled: newValue)
                    }
                
                Spacer()
                
                Image(systemName: launchAtLogin.isEnabled ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(launchAtLogin.isEnabled ? .green : .secondary)
            }
            
            Text("Start TEAM Stock Tracker automatically when your Mac starts")
                .font(.caption)
                .foregroundColor(.secondary)
                .padding(.leading, 20)
        }
    }
}

// Custom checkbox style
struct CheckboxToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        Button {
            configuration.isOn.toggle()
        } label: {
            HStack {
                Image(systemName: configuration.isOn ? "checkmark.square.fill" : "square")
                    .foregroundColor(configuration.isOn ? .blue : .secondary)
                configuration.label
            }
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// Launch at login manager
class LaunchAtLoginManager: ObservableObject {
    @Published var isEnabled: Bool = false
    
    private let launchAtLoginKey = "LaunchAtLogin"
    private let bundleIdentifier = "com.atlassian.TEAMStockTracker"
    
    init() {
        // Check current status
        isEnabled = UserDefaults.standard.bool(forKey: launchAtLoginKey)
        
        // For macOS 13+ using SMAppService
        if #available(macOS 13.0, *) {
            checkSMAppServiceStatus()
        } else {
            // Fallback for older macOS versions
            checkLegacyLaunchAgentStatus()
        }
        
        print("🚀 Launch at login status: \(isEnabled)")
    }
    
    func setLaunchAtLogin(enabled: Bool) {
        print("🔧 Setting launch at login: \(enabled)")
        
        if #available(macOS 13.0, *) {
            setSMAppService(enabled: enabled)
        } else {
            setLegacyLaunchAgent(enabled: enabled)
        }
        
        // Save preference
        UserDefaults.standard.set(enabled, forKey: launchAtLoginKey)
        isEnabled = enabled
    }
    
    @available(macOS 13.0, *)
    private func checkSMAppServiceStatus() {
        let service = SMAppService.mainApp
        isEnabled = service.status == .enabled
    }
    
    @available(macOS 13.0, *)
    private func setSMAppService(enabled: Bool) {
        let service = SMAppService.mainApp
        
        do {
            if enabled {
                try service.register()
                print("✅ Successfully registered for launch at login")
            } else {
                try service.unregister()
                print("✅ Successfully unregistered from launch at login")
            }
        } catch {
            print("❌ Failed to \(enabled ? "register" : "unregister") launch at login: \(error)")
        }
    }
    
    // Fallback method for macOS 12 and earlier
    private func checkLegacyLaunchAgentStatus() {
        // This is a simplified check - in reality you'd check if the app is in login items
        isEnabled = UserDefaults.standard.bool(forKey: launchAtLoginKey)
    }
    
    private func setLegacyLaunchAgent(enabled: Bool) {
        // For older macOS versions, we'll use a simpler approach
        // This would typically involve creating/removing a launch agent plist
        print("⚠️ Legacy launch at login for macOS < 13.0")
        
        if enabled {
            addToLoginItems()
        } else {
            removeFromLoginItems()
        }
    }
    
    private func addToLoginItems() {
        let appPath = Bundle.main.bundlePath
        let script = """
        tell application "System Events"
            make login item at end with properties {path:"\(appPath)", hidden:false}
        end tell
        """
        
        var error: NSDictionary?
        if let scriptObject = NSAppleScript(source: script) {
            scriptObject.executeAndReturnError(&error)
            if let error = error {
                print("❌ Error adding to login items: \(error)")
            } else {
                print("✅ Added to login items successfully")
            }
        }
    }
    
    private func removeFromLoginItems() {
        let appName = Bundle.main.object(forInfoDictionaryKey: "CFBundleName") as? String ?? "TEAMStockTracker"
        let script = """
        tell application "System Events"
            delete login item "\(appName)"
        end tell
        """
        
        var error: NSDictionary?
        if let scriptObject = NSAppleScript(source: script) {
            scriptObject.executeAndReturnError(&error)
            if let error = error {
                print("❌ Error removing from login items: \(error)")
            } else {
                print("✅ Removed from login items successfully")
            }
        }
    }
}