import SwiftUI

struct RootView: View {
    
    @Environment(NavigationCoordinator.self) var coordinator
    @State private var isLoading = true

    var body: some View {
        ZStack {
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

            if isLoading {
                LoadingView()
                    .transition(.opacity)
            }
        }
        .task {
            await Task.yield()
            isLoading = false
        }
    }
}
