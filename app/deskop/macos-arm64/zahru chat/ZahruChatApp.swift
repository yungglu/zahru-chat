//
//  ZahruChatApp.swift
//  MyApp
//
//  Created by Max Choi on 12/30/26.
//

import SwiftUI

@main
struct ZahruChatApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @StateObject private var bridge = Bridge()

    var body: some Scene {
        WindowGroup {
            ContentView(bridge: bridge)
                .preferredColorScheme(.dark)
                .frame(minWidth: 900, minHeight: 560)
        }
        .defaultSize(width: 1200, height: 800)
        .windowStyle(.hiddenTitleBar)
        .commands {
            CommandGroup(replacing: .newItem) { }

            CommandGroup(after: .appInfo) {
                Button("Reload") { bridge.reload() }
                    .keyboardShortcut("r", modifiers: .command)
            }

            CommandMenu("Chat") {
                Button("Send Message") { bridge.send() }
                    .keyboardShortcut(.return, modifiers: .command)

                Button("Focus Composer") { bridge.focusComposer() }
                    .keyboardShortcut("k", modifiers: .command)

                Divider()

                Button("Toggle Channels") { bridge.toggleChannels() }
                    .keyboardShortcut("1", modifiers: .command)

                Button("Toggle Members") { bridge.toggleMembers() }
                    .keyboardShortcut("2", modifiers: .command)

                Divider()

                Button("Announcements") { bridge.showAnnouncements() }
                    .keyboardShortcut("a", modifiers: [.command, .shift])

                Button("My Profile") { bridge.openProfile() }
                    .keyboardShortcut("p", modifiers: [.command, .shift])

                Button("Settings…") { bridge.openSettings() }
                    .keyboardShortcut(",", modifiers: .command)

                Divider()

                Button("Close Overlays") { bridge.closeOverlays() }
                    .keyboardShortcut(.escape, modifiers: [])
            }

            CommandGroup(replacing: .help) {
                Button("Open in Default Browser") { bridge.openInBrowser() }
            }
        }
    }
}
