//
//  AliasApp.swift
//  Alias
//
//  Created by Павел Ленкевич on 5.03.25.
//

import SwiftUI
import RevenueCat

@main
struct AliasApp: App {
    
    var gameManager = GameManager()
    var coordinator = NavigationCoordinator()
    var audioManager = AudioManager.shared
    
    @AppStorage("SelectedLanguage") var selectedLanguage = Locale.current.language.languageCode?.identifier ?? "en"
    @State private var isReloading = false
    
    init() {
        Purchases.configure(withAPIKey: "Public API key")
    }
    
    var body: some Scene {
        WindowGroup {
                RootView()
                    .environment(gameManager)
                    .environment(coordinator)
                    .environment(audioManager)
                    .environment(\.locale, Locale(identifier: selectedLanguage))
                    .id(selectedLanguage) // 💥 пересоздание дерева
        }
    }
}
