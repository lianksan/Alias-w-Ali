//
//  TeamsManager.swift
//  Alias
//
//  Created by Павел Ленкевич on 24.03.25.
//

import Foundation

@Observable
class TeamsManager {
    
    var teams: [Team] = []
    private(set) var defaultTeamNames: [String] = []
    private var currentLanguage: AppLanguage?

    init() {
        loadTeamNamesForCurrentLanguageIfNeeded()
        
        addNewTeam()
        addNewTeam()

        NotificationCenter.default.addObserver(
            forName: UserDefaults.didChangeNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            self?.loadTeamNamesForCurrentLanguageIfNeeded()
        }
    }

    private func loadTeamNamesForCurrentLanguageIfNeeded() {
        let selectedLanguage = AppLanguage.current()
        guard selectedLanguage != currentLanguage else { return }

        currentLanguage = selectedLanguage
        let filename = "teams_\(selectedLanguage.rawValue)"
        defaultTeamNames = loadStringArray(from: filename) ?? []
        applyDefaultNamesToTeams()
    }
    
    func addNewTeam() {
        let usedNames = Set(teams.map { $0.name })
        let availableNames = defaultTeamNames.filter { !usedNames.contains($0) }
        let name = availableNames.randomElement() ?? "Team \(teams.count + 1)"
        teams.append(Team(name: name))
    }
    func removeTeam(_ team: Team) {
        teams.removeAll { $0.id == team.id }
    }
    
    var currentTeamIndex: Int = 0
    var currentTeam: Team {
        teams[currentTeamIndex]
    }
    func goToNextTeam() {
        currentTeamIndex = (currentTeamIndex + 1) % teams.count
    }
    
    func addPoints(to team: Team, _ points: Int) {
        if let index = teams.firstIndex(where: { $0.id == team.id }) {
            teams[index].score += points
        }
    }

    private func applyDefaultNamesToTeams() {
        guard !teams.isEmpty else { return }

        var iterator = defaultTeamNames.makeIterator()
        var fallbackIndex = 1

        for index in teams.indices {
            if let name = iterator.next() {
                teams[index].name = name
            } else {
                teams[index].name = "Team \(fallbackIndex)"
                fallbackIndex += 1
            }
        }
    }
}
