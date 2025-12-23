import SwiftUI

@Observable
class NavigationCoordinator {
    
    var path = NavigationPath()
    
    func bindingForPath() -> Binding<NavigationPath> {
        Binding(
            get: { self.path },
            set: { self.path = $0 }
        )
    }
    
    func goToTeams() {
        path.append("teams")
    }
    
    func goToWords() {
        path.append("words")
    }
    
    func goToPreparing() {
        path.append("preparing")
    }
    
    func goToCountdown() {
        path.append("countdown")
    }
    
    func goToRound() {
        path.append("round")
    }
    
    func goToCorrecting() {
        path.append("correcting")
    }
    
    func goToFinal() {
        path.append("final")
    }
    
    func goBack() {
        if !path.isEmpty {
            path.removeLast()
        }
    }
    
    func reset() {
        guard path.count > 1 else { return }
        path.removeLast(path.count - 1)
    }
}
