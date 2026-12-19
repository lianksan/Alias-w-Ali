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

        // Game can only end after a full cycle, so every team gets the same number of turns.
        guard teamsManager.currentTeamIndex == 0 else { return }
        roundManager.roundNumber += 1

        let scores = teamsManager.teams.map { $0.score }
        guard let maxScore = scores.max(), maxScore >= roundManager.pointsToWin else { return }

        // Tie for first place: keep playing full rounds until there is a single leader.
        guard scores.filter({ $0 == maxScore }).count == 1 else { return }

        for i in teamsManager.teams.indices {
            teamsManager.teams[i].isWinner = teamsManager.teams[i].score == maxScore
        }
        isGameOver = true
    }
    
    func newGame() {
        isGameOver = false
        teamsManager.currentTeamIndex = 0
        roundManager.roundNumber = 1
        for index in teamsManager.teams.indices {
            teamsManager.teams[index].score = 0
            teamsManager.teams[index].isWinner = false
        }
        roundWordsStorage.clear()
        wordsManager.resetGameWords()
    }

    func ensureWordIsAvailable() {
        if wordsManager.choosenWordsSet.isEmpty {
            wordsManager.refillFromSelectedLevels()
        }

        if wordsManager.currentWord == nil && !wordsManager.choosenWordsSet.isEmpty {
            wordsManager.generateNewWord()
        }
    }
}
