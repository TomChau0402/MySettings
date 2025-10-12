//
//  MySettingsApp.swift
//  MySettings
//

//

import SwiftUI

@main
struct MySettingsApp: App {
    @AppStorage(SettingsKeys.theme) private var themeRaw: String = Theme.system.rawValue
    @AppStorage(SettingsKeys.accent) private var accentRaw: String = Accent.orange.rawValue
    @AppStorage(SettingsKeys.fontSize) private var fontSize: Double = 16
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .tint(Accent(rawValue: accentRaw)? .swiftUIColor ?? .orange)
                .preferredColorScheme(Theme(rawValue: themeRaw)? .colorScheme)
        }
    }
}
