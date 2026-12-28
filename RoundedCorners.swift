import AppKit
import CoreGraphics

enum CornerSide {
    case left, right
}

class CornerMaskView: NSView {
    let radius: CGFloat
    let side: CornerSide

    init(radius: CGFloat, side: CornerSide) {
        self.radius = radius
        self.side = side
        super.init(frame: NSRect(
            x: 0, y: 0, width: radius, height: radius
        ))
    }

    required init?(coder: NSCoder) {
        fatalError("Not supported")
    }

    override func draw(_ dirtyRect: NSRect) {
        guard let ctx = NSGraphicsContext.current?.cgContext else {
            return
        }

        ctx.setFillColor(NSColor.black.cgColor)
        ctx.fill(bounds)

        ctx.setBlendMode(.clear)

        let x: CGFloat = side == .left ? 0 : -radius

        ctx.fillEllipse(in: CGRect(
            x: x, y: 0,
            width: radius * 2,
            height: radius * 2
        ))

        ctx.setBlendMode(.normal)
    }
}

class RoundedCornersController {
    private let radius: CGFloat = 16
    private var panels: [NSPanel] = []

    init() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(displayChanged),
            name: NSApplication.didChangeScreenParametersNotification,
            object: nil
        )

        rebuild()
    }

    @objc private func displayChanged() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            self.rebuild()
        }
    }

    private func rebuild() {
        panels.forEach { $0.close() }
        panels.removeAll()

        // Identify the MacBook's built-in display only.
        guard let screen = NSScreen.screens.first(where: { screen in
            guard let number = screen.deviceDescription[
                NSDeviceDescriptionKey("NSScreenNumber")
            ] as? NSNumber else {
                return false
            }

            return CGDisplayIsBuiltin(
                CGDirectDisplayID(number.uint32Value)
            ) != 0
        }) else {
            return
        }

        for side in [CornerSide.left, .right] {
            let x = side == .left
                ? screen.frame.minX
                : screen.frame.maxX - radius

            let panel = NSPanel(
                contentRect: NSRect(
                    x: x,
                    y: screen.frame.minY,
                    width: radius,
                    height: radius
                ),
                styleMask: [.borderless, .nonactivatingPanel],
                backing: .buffered,
                defer: false
            )

            panel.isOpaque = false
            panel.backgroundColor = .clear
            panel.hasShadow = false
            panel.ignoresMouseEvents = true
            panel.level = .screenSaver

            panel.collectionBehavior = [
                .canJoinAllSpaces,
                .fullScreenAuxiliary,
                .stationary
            ]

            panel.contentView = CornerMaskView(
                radius: radius,
                side: side
            )

            panel.orderFrontRegardless()
            panels.append(panel)
        }
    }
}

let app = NSApplication.shared
app.setActivationPolicy(.accessory)

let controller = RoundedCornersController()

app.run()
