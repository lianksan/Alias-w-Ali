import SwiftUI

enum Route: Hashable {
    case teams
    case words
    /// `turn` makes each turn's screens unique, so moving to the next turn
    /// is a push of a fresh screen instead of a pop back to an old one.
    case preparing(turn: Int)
    case round(turn: Int)
    case final
}

@Observable
class NavigationCoordinator {

    var path: [Route] = []

    /// Incremented on every new turn; feeds `Route.preparing` / `Route.round`.
    private var turn = 0

    func bindingForPath() -> Binding<[Route]> {
        Binding(
            get: { self.path },
            set: { self.path = $0 }
        )
    }

    func goToTeams() {
        path.append(.teams)
    }

    func goToWords() {
        path.append(.words)
    }

    /// First turn of a game (from the words screen).
    func goToPreparing() {
        turn += 1
        path.append(.preparing(turn: turn))
    }

    func goToRound() {
        path.append(.round(turn: turn))
    }

    /// Next turn: replaces the finished turn's Preparing + Round screens
    /// so the stack doesn't grow with every turn.
    func goToNextTurn() {
        dropCurrentTurn()
        turn += 1
        path.append(.preparing(turn: turn))
    }

    func goToFinal() {
        dropCurrentTurn()
        path.append(.final)
    }

    func goBack() {
        if !path.isEmpty {
            path.removeLast()
        }
    }

    /// Back to the Teams screen.
    func reset() {
        guard path.count > 1 else { return }
        path.removeLast(path.count - 1)
    }

    /// Single assignment (instead of several removeLast calls) so SwiftUI
    /// sees one path change and animates it as a single push.
    private var pathWithoutTurnScreens: [Route] {
        var trimmed = path
        while let last = trimmed.last, last.isTurnScreen {
            trimmed.removeLast()
        }
        return trimmed
    }
}

private extension Route {
    var isTurnScreen: Bool {
        switch self {
        case .preparing, .round: return true
        default: return false
        }
    }
}
