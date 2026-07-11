import Combine
import Foundation

final class CharacterController {

    private let tracker = MouseTracker()
    private let window: CharacterWindow

    private var cancellables = Set<AnyCancellable>()

    init(window: CharacterWindow) {

        self.window = window

        tracker.$position
            .sink { [weak self] point in

                self?.window.move(
                    to: CGPoint(
                        x: point.x + 20,
                        y: point.y - 40
                    )
                )
            }
            .store(in: &cancellables)

        tracker.start()
    }
}
