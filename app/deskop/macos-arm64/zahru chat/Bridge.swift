//
//  Bridge.swift
//  MyApp
//
//  Created by Max Choi on 12/30/26.
//


import AppKit
import Combine
import WebKit
import UserNotifications


final class Bridge: NSObject, ObservableObject, WKScriptMessageHandler {
    @Published var title: String = "zahru chat"
    @Published var isLoaded: Bool = false
    @Published var isLoggedIn: Bool = false
    @Published var unreadCount: Int = 0

    weak var webView: WKWebView?

    private var loadTime: Date?
    private var lastNotifyTime = Date.distantPast
    private var lastNotifySender = ""

    // MARK: JS → Swift

    func userContentController(
        _ userContentController: WKUserContentController,
        didReceive message: WKScriptMessage
    ) {
        guard
            let body = message.body as? [String: Any],
            let type = body["type"] as? String
        else { return }

        let data = body["data"] as? [String: Any] ?? [:]

        switch type {
        case "ready":
            loadTime = Date()
            if let t = data["title"] as? String, !t.isEmpty { title = t }

        case "title":
            if let t = data["title"] as? String, !t.isEmpty { title = t }

        case "gate":
            isLoggedIn = !(data["hidden"] as? Bool ?? false)

        case "message":
            handleIncomingMessage(data)

        default:
            break
        }
    }

    private func handleIncomingMessage(_ data: [String: Any]) {
        let isMe = data["isMe"] as? Bool ?? false
        if isMe { return }

        // Ignore the initial burst right after load.
        if let loadTime, Date().timeIntervalSince(loadTime) < 2 { return }

        let who = (data["who"] as? String) ?? "Someone"
        let text = (data["text"] as? String) ?? ""

        // Only notify when the app is not frontmost.
        if NSApp.isActive { return }

        // Debounce rapid messages from the same sender.
        let now = Date()
        if who == lastNotifySender, now.timeIntervalSince(lastNotifyTime) < 3 { return }
        lastNotifySender = who
        lastNotifyTime = now

        NotificationManager.shared.notify(title: who, body: text)
    }

    // MARK: Swift → JS commands

    func send()             { evaluate("window.__zahru?.send()") }
    func focusComposer()    { evaluate("window.__zahru?.focusComposer()") }
    func openSettings()     { evaluate("window.__zahru?.openSettings()") }
    func openProfile()      { evaluate("window.__zahru?.openProfile()") }
    func toggleChannels()   { evaluate("window.__zahru?.toggleChannels()") }
    func toggleMembers()    { evaluate("window.__zahru?.toggleMembers()") }
    func showAnnouncements(){ evaluate("window.__zahru?.showAnnouncements()") }
    func closeOverlays()    { evaluate("window.__zahru?.closeOverlays()") }

    func reload() {
        webView?.reload()
    }

    func openInBrowser() {
        guard let url = webView?.url else { return }
        NSWorkspace.shared.open(url)
    }

    private func evaluate(_ js: String) {
        guard let webView else { return }
        webView.evaluateJavaScript(js) { _, error in
            if let error {
                print("[bridge] JS error:", error.localizedDescription)
            }
        }
    }
}
