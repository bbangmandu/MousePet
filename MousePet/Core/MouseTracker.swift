import AppKit
import Combine

final class MouseTracker: ObservableObject {

    @Published var position: CGPoint = .zero

    private var timer: Timer?

    func start() {

        timer = Timer.scheduledTimer(
            withTimeInterval: 1.0 / 60.0,
            repeats: true
        ) { [weak self] _ in

            self?.position = NSEvent.mouseLocation
        }
    }
}
