//
//  AliasApp.swift
//  Alias
//
//  Created by Павел Ленкевич on 5.03.25.
//

import SwiftUI

@main
struct AliasApp: App {
    
    @State private var gameManager: GameManager
    @State private var coordinator = NavigationCoordinator()
    @State private var audioManager = AudioManager.shared
    
    @AppStorage private var selectedLanguage: AppLanguage
    
    init() {
        // The managers load words and team names on creation, so the language must be stored
        // first. Don't give gameManager an inline default: it would run before this line.
        let language = AppLanguage.resolve()
        _selectedLanguage = AppStorage(wrappedValue: language, AppLanguage.storageKey)
        _gameManager = State(initialValue: GameManager())
    }
    
    var body: some Scene {
        WindowGroup {
                RootView()
                    .environment(gameManager)
                    .environment(coordinator)
                    .environment(audioManager)
                    .environment(\.locale, selectedLanguage.locale)
                    .id(selectedLanguage) // 💥 пересоздание дерева
        }
    }
}
