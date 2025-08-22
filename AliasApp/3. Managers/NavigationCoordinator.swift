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
    
    func goToSettings() {
        path.append("settings")
    }
    
    func goToWords() {
        path.append("words")
    }
    
    func goToPreparing() {
        path.append("preparing")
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
        path.removeLast(path.count - 1)
    }
}
