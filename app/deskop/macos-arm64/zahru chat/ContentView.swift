//
//  ContentView.swift
//  MyApp
//
//  Created by Max Choi on 12/30/26.
//

import SwiftUI
import AppKit

struct ContentView: View {
    @ObservedObject var bridge: Bridge

    var body: some View {
        Group {
            if let url = Self.startURL {
                WebView(startURL: url, bridge: bridge)
            } else {
                VStack(spacing: 10) {
                    Text("Missing index.html")
                        .font(.title2).bold()
                    Text("Add index.html to the app target's Copy Bundle Resources.")
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.black)
            }
        }
        .ignoresSafeArea()
        .onChange(of: bridge.title) { _, newTitle in
            NSApp.windows.first?.title = newTitle
        }
    }

    private static let startURL: URL? = {
        if let url = Bundle.main.url(forResource: "index", withExtension: "html", subdirectory: "web") {
            return url
        }
        if let url = Bundle.main.url(forResource: "index", withExtension: "html") {
            return url
        }
        return Bundle.main.urls(forResourcesWithExtension: "html", subdirectory: nil)?.first
    }()
}
