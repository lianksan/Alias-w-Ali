//
//  Words.swift
//  Alias
//
//  Created by Павел Ленкевич on 9.03.25.
//

import Foundation

struct WordsSet: Codable, Identifiable {
    var id = UUID()
    let title: String
    let example: String
    let icon: String
    let words: [String]
    
    private enum CodingKeys: String, CodingKey {
        case title, example, icon, words
    }
}

func loadWordsData(from filename: String) -> [WordsSet]? {
    guard let url = Bundle.main.url(forResource: filename, withExtension: "json") else {
        print("JSON file not found: \(filename).json")
        return nil
    }

    do {
        let data = try Data(contentsOf: url)
        let decoder = JSONDecoder()
        let wordsData = try decoder.decode([WordsSet].self, from: data)
        return wordsData
    } catch {
        print("Error decoding JSON: \(error)")
        return nil
    }
}

struct RoundWord: Identifiable, Equatable {
    let id = UUID()
    let word: String
    var isGuessed: Bool
}
