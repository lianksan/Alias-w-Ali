import SwiftUI

struct RootView: View {
    
    @Environment(NavigationCoordinator.self) var coordinator

    var body: some View {
        NavigationStack(path: coordinator.bindingForPath()) {
            HomeView()
                .navigationDestination(for: String.self) { destination in
                    switch destination {
                    case "settings":
                        GameSettingsView()
                    case "words":
                        WordsChoosingView()
                    case "preparing":
                        PreparingView()
                    case "round":
                        RoundView()
                    case "correction":
                        TurnCorrectingView()
                    case "final":
                        FinalView()
                    default:
                        EmptyView()
                    }
                }
        }
    }
}
