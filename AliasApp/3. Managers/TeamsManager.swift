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
    private var lastLanguage: String?

    init() {
        loadTeamNamesForCurrentLanguage()
        
        addNewTeam()
        addNewTeam()

        NotificationCenter.default.addObserver(
            forName: UserDefaults.didChangeNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            self?.loadTeamNamesForCurrentLanguage()
        }
    }


    private func loadTeamNamesForCurrentLanguage() {
        let lang = UserDefaults.standard.string(forKey: "SelectedLanguage") ?? "en"
        let filename = "teams_\(lang)"
        defaultTeamNames = loadStringArray(from: filename) ?? []

        let languageChanged = lastLanguage != nil && lang != lastLanguage
        lastLanguage = lang

        if languageChanged {
            applyDefaultNamesToTeams()
        }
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
    
    func updateTeamName(_ team: Team, newName: String) {
        if let index = teams.firstIndex(where: { $0.id == team.id }) {
            teams[index].name = newName
        }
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
