//
//  RoundManager.swift
//  Alias
//
//  Created by Павел Ленкевич on 24.03.25.
//

import Foundation

@Observable
class RoundManager {
    
    var roundNumber: Int = 1
    var roundTime: Int = 30
    var pointsToWin: Int = 100

    func nextRound() {
        roundNumber += 1
    }
}
