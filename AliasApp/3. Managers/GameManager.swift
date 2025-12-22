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
        roundWordsStorage.addSkipped(word: wordsManager.choosenWordsSet[wordsManager.currentWordIndex])
        if skipPenaltyEnabled {
            teamsManager.addPoints(to: teamsManager.currentTeam, -1)
        }
        wordsManager.removeUsedWord()
        if wordsManager.choosenWordsSet.isEmpty {
            wordsManager.choosenWordsSet = wordsManager.wordsLevels.flatMap { $0.words }
        }
        wordsManager.generateNewWord()
    }

    func guessTheWord() {
        roundWordsStorage.addGuessed(word: wordsManager.choosenWordsSet[wordsManager.currentWordIndex])
        wordsManager.removeUsedWord()
        if wordsManager.choosenWordsSet.isEmpty {
            wordsManager.choosenWordsSet = wordsManager.wordsLevels.flatMap { $0.words }
        }
        wordsManager.generateNewWord()
    }

    func nextTurn() {
        teamsManager.addPoints(to: teamsManager.currentTeam, roundWordsStorage.guessedCount)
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
}
