import Foundation

@Observable
class RoundWordsStorage {
    
    private(set) var words: [RoundWord] = [
//        RoundWord(word: "Apple", isGuessed: true),
//        RoundWord(word: "Dog", isGuessed: true),
//        RoundWord(word: "Decomposition", isGuessed: false),
//        RoundWord(word: "Computer", isGuessed: true),
//        RoundWord(word: "Coffee", isGuessed: false),
//        RoundWord(word: "Orange", isGuessed: false),
    ]
    
    var guessedCount: Int {
        words.filter { $0.isGuessed }.count
    }

    var missedCount: Int {
        words.filter { !$0.isGuessed }.count
    }

    func calculatePoints(applySkipPenalty: Bool) -> Int {
        guessedCount - (applySkipPenalty ? missedCount : 0)
    }
    
    func toggleGuess(for word: RoundWord) {
        if let index = words.firstIndex(where: { $0.id == word.id }) {
            words[index].isGuessed.toggle()
        }
    }

    func addSkipped(word: String) {
        words.append(RoundWord(word: word, isGuessed: false))
    }

    func addGuessed(word: String) {
        words.append(RoundWord(word: word, isGuessed: true))
    }

    func clear() {
        words.removeAll()
    }
}
