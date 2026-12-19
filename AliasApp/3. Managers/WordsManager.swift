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
    
    /// Words still available in the current game.
    var choosenWordsSet: [String] = []
    var currentWordIndex: Int = -1
    /// Titles of the levels picked for the current game; used to refill the pool when it runs out.
    private var selectedLevelTitles: Set<String> = []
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
        resetGameWords()
    }

    func startGame(withLevels titles: Set<String>) {
        selectedLevelTitles = titles
        choosenWordsSet = wordsForSelectedLevels()
        generateNewWord()
    }

    /// Called when every word of the selected levels has been used:
    /// starts over with the same levels (words may repeat), never with levels the players didn't pick.
    func refillFromSelectedLevels() {
        choosenWordsSet = wordsForSelectedLevels()
        currentWordIndex = -1
    }

    func resetGameWords() {
        selectedLevelTitles = []
        choosenWordsSet = []
        currentWordIndex = -1
    }

    private func wordsForSelectedLevels() -> [String] {
        wordsLevels
            .filter { selectedLevelTitles.contains($0.title) }
            .flatMap { $0.words }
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
