// Independent app identity using system symbols; no upstream artwork.
import AppKit

@MainActor
enum AppIcons {
    static let appIcon = NSImage(systemSymbolName: "folder.fill", accessibilityDescription: AppInfo.name)
    static let trayGlyph = NSImage(systemSymbolName: "gearshape.fill", accessibilityDescription: AppInfo.name)
}
