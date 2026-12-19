import SwiftUI

struct RootView: View {
    
    @Environment(NavigationCoordinator.self) var coordinator

    var body: some View {
        NavigationStack(path: coordinator.bindingForPath()) {
            HomeView()
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .teams:
                        TeamsSettingView()
                    case .words:
                        WordsChoosingView()
                    case .preparing:
                        PreparingView()
                    case .round:
                        RoundView()
                    case .final:
                        FinalView()
                    }
                }
        }
    }
}
