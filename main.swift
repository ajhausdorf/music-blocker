// MusicBlocker: closes Apple Music whenever something launches it.
// No network access, no files read or written, no other programs run.
import Cocoa

let blockedBundleID = "com.apple.Music"

final class AppDelegate: NSObject, NSApplicationDelegate {
    private let statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
    private let toggleItem = NSMenuItem(title: "Block Apple Music", action: #selector(toggle), keyEquivalent: "")
    private var blocking = true  // Always starts on; turning it off lasts until the next start.

    func applicationDidFinishLaunching(_ notification: Notification) {
        let menu = NSMenu()
        toggleItem.target = self
        menu.addItem(toggleItem)
        menu.addItem(.separator())
        menu.addItem(NSMenuItem(title: "Quit MusicBlocker", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"))
        statusItem.menu = menu
        updateUI()

        // willLaunch catches Music early; didLaunch is a second chance if that was too early.
        let center = NSWorkspace.shared.notificationCenter
        for name in [NSWorkspace.willLaunchApplicationNotification, NSWorkspace.didLaunchApplicationNotification] {
            center.addObserver(self, selector: #selector(appLaunched), name: name, object: nil)
        }
    }

    @objc private func appLaunched(_ note: Notification) {
        guard blocking,
            let app = note.userInfo?[NSWorkspace.applicationUserInfoKey] as? NSRunningApplication,
            app.bundleIdentifier == blockedBundleID
        else { return }
        let sent = app.forceTerminate()
        NSLog("Blocked Apple Music launch (pid %d, terminate sent: %@)", app.processIdentifier, sent ? "yes" : "no")
    }

    @objc private func toggle() {
        blocking.toggle()
        updateUI()
    }

    private func updateUI() {
        toggleItem.state = blocking ? .on : .off
        statusItem.button?.title = "♪"
        statusItem.button?.appearsDisabled = !blocking
        statusItem.button?.toolTip = blocking ? "Apple Music is blocked" : "Apple Music is allowed"
    }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()
