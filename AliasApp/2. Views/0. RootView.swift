import SwiftUI

struct RootView: View {
    
    @Environment(NavigationCoordinator.self) var coordinator

    var body: some View {
        NavigationStack(path: coordinator.bindingForPath()) {
            HomeView()
                .navigationDestination(for: String.self) { destination in
                    switch destination {
                    case "teams":
                        TeamsSettingView()
                    case "words":
                        WordsChoosingView()
                    case "preparing":
                        PreparingView()
                    case "countdown":
                        CountDownView()
                    case "round":
                        RoundView()
                    case "correcting":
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
