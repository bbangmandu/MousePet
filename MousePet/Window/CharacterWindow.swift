import AppKit
import SwiftUI

final class CharacterWindow {

    let window: NSWindow

    init() {

        let contentView = CharacterView()

        window = NSWindow(
            contentRect: NSRect(x: 100, y: 100, width: 80, height: 80),
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )

        window.contentView = NSHostingView(rootView: contentView)

        window.isOpaque = false
        window.backgroundColor = .clear
        window.level = .floating
        window.ignoresMouseEvents = true

        window.makeKeyAndOrderFront(nil)
    }

    func move(to point: CGPoint) {
        window.setFrameOrigin(point)
    }
}
