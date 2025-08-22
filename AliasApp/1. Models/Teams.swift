//
//  Teams.swift
//  Alias
//
//  Created by Павел Ленкевич on 5.03.25.
//

import Foundation
import SwiftUI

struct Team: Identifiable {
    
    let id = UUID()
    var name: String
    var playersCount: Int = 2
    var score: Int = 0
    var isWinner: Bool = false
    
}

func loadStringArray(from filename: String) -> [String]? {
    guard let url = Bundle.main.url(forResource: filename, withExtension: "json") else {
        print("JSON file not found: \(filename).json")
        return nil
    }

    do {
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode([String].self, from: data)
    } catch {
        print("Error decoding team names: \(error)")
        return nil
    }
}
