//
//  ContentView.swift
//  MySettings

import SwiftUI

struct ContentView: View {
    @AppStorage(SettingsKeys.theme) private var themeRaw: String = Theme.system.rawValue
    @AppStorage(SettingsKeys.fontSize) private var fontSize: Double = 16
    @AppStorage(SettingsKeys.accent) private var accentRaw: String = Accent.orange.rawValue
    
    var body: some View {
        NavigationStack {
            VStack (spacing: 24) {
                //Preview pane reflect settings
                VStack(spacing: 8) {
                    Text("Preview Headibe")
                        .font(.system(size: fontSize + 4, weight: .semibold, design: .default))
                        .foregroundStyle(.secondary)
                    HStack {
                        Button("Primary Action") {}
                            .buttonStyle(.borderedProminent)
                        Button("Secondary") {}
                            .buttonStyle(.bordered)
                    }
                    
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(RoundedRectangle(cornerRadius: 16).fill(Color(.secondarySystemBackground)))
                
                // Quick indicators
                HStack(spacing: 12) {
                    Label(Theme(rawValue: themeRaw)?.title ?? "System", systemImage: "circle.lefthalf.filled")
                    Label(Accent(rawValue: accentRaw)?.title ?? "Orange", systemImage: "paintpalette")
                    Label("Font: \(Int(fontSize)) pt", systemImage: "textformat.size")
                }
                .font(.subheadline)
                .foregroundStyle(.secondary)
                
                Spacer()
            }
            .padding()
            .navigationTitle("My Settings")
            .toolbar {
                NavigationLink {
                    SettingsView()
                } label: {
                    Label("Settings", systemImage: "gearshape")
                }
                }
            }
        }
    }
#Preview {
    ContentView()
}
