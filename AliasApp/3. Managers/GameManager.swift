//
//  GameManager.swift
//  Alias
//
//  Created by Павел Ленкевич on 5.03.25.
//

import Foundation
import Observation

@Observable
class GameManager {
    
    var teamsManager = TeamsManager()
    var wordsManager = WordsManager()
    var roundManager = RoundManager()
    var roundWordsStorage = RoundWordsStorage()
    
    var skipPenaltyEnabled: Bool = false
    var isGameOver = false

    func skipTheWord() {
        ensureWordIsAvailable()
        guard let currentWord = wordsManager.currentWord else { return }

        roundWordsStorage.addSkipped(word: currentWord)
        wordsManager.removeUsedWord()
        ensureWordIsAvailable()
    }

    func guessTheWord() {
        ensureWordIsAvailable()
        guard let currentWord = wordsManager.currentWord else { return }

        roundWordsStorage.addGuessed(word: currentWord)
        wordsManager.removeUsedWord()
        ensureWordIsAvailable()
    }

    func nextTurn() {
        let roundPoints = roundWordsStorage.calculatePoints(applySkipPenalty: skipPenaltyEnabled)
        teamsManager.addPoints(to: teamsManager.currentTeam, roundPoints)
        roundWordsStorage.clear()
        teamsManager.goToNextTeam()
        if teamsManager.currentTeamIndex == 0 {
            roundManager.roundNumber += 1
            if teamsManager.teams.contains(where: { $0.score > roundManager.pointsToWin }) {
                let maxScore = teamsManager.teams.map { $0.score }.max() ?? 0
                for i in teamsManager.teams.indices {
                    teamsManager.teams[i].isWinner = teamsManager.teams[i].score == maxScore
                }
                isGameOver = true
            }
        }
    }
    
    func newGame() {
        isGameOver = false
        teamsManager.currentTeamIndex = 0
        roundManager.roundNumber = 1
        for index in teamsManager.teams.indices {
            teamsManager.teams[index].score = 0
            teamsManager.teams[index].isWinner = false
        }
        wordsManager.choosenWordsSet = []
        wordsManager.currentWordIndex = -1
    }

    func ensureWordIsAvailable() {
        if wordsManager.choosenWordsSet.isEmpty {
            wordsManager.choosenWordsSet = wordsManager.wordsLevels.flatMap { $0.words }
        }

        if wordsManager.currentWord == nil && !wordsManager.choosenWordsSet.isEmpty {
            wordsManager.generateNewWord()
        }
    }
}
