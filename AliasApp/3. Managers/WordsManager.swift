//
//  WordsManager.swift
//  Alias
//
//  Created by Павел Ленкевич on 24.03.25.
//


import Foundation
import SwiftUI

@Observable
class WordsManager {
    
    var wordsLevels: [WordsSet] = []
    
    var choosenWordsSet: [String] = []
    var currentWordIndex: Int = -1
    private var currentLanguage: String?

    init() {
        loadWordsForCurrentLanguageIfNeeded()

        NotificationCenter.default.addObserver(
            forName: UserDefaults.didChangeNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            self?.loadWordsForCurrentLanguageIfNeeded()
        }
    }

    private func loadWordsForCurrentLanguageIfNeeded() {
        let selectedLanguage = UserDefaults.standard.string(forKey: "SelectedLanguage") ?? "en"
        guard selectedLanguage != currentLanguage else { return }

        currentLanguage = selectedLanguage
        let filename = "words_free_\(selectedLanguage)"
        wordsLevels = loadWordsData(from: filename) ?? []
        choosenWordsSet = []
        currentWordIndex = -1
    }

    func generateNewWord() {
        if choosenWordsSet.isEmpty {
            currentWordIndex = -1
        } else {
            currentWordIndex = choosenWordsSet.indices.randomElement() ?? -1
        }
    }

    func removeUsedWord() {
        guard currentWordIndex >= 0, currentWordIndex < choosenWordsSet.count else { return }
        choosenWordsSet.remove(at: currentWordIndex)
        currentWordIndex = -1
    }

    var currentWord: String? {
        guard currentWordIndex >= 0, currentWordIndex < choosenWordsSet.count else { return nil }
        return choosenWordsSet[currentWordIndex]
    }
}
