import Foundation

/// A set of scrambled words to unjumble, each with its clue as a hint.
public struct ScrambleRound: Codable, Hashable, Sendable {
    public struct Item: Codable, Hashable, Sendable, Identifiable {
        public var id: String { answer }
        public let answer: String
        public let letters: [String]   // scrambled, one letter each
        public let clue: String
    }
    public let items: [Item]
}

public enum ScrambleGenerator {
    public static func generate(seed: UInt64, difficulty: Difficulty) -> ScrambleRound {
        var rng = SeededRandom(seed: seed)
        let lengths: ClosedRange<Int> = switch difficulty {
        case .easy: 4...5
        case .medium: 5...6
        case .hard: 7...9
        }
        let pool = rng.shuffled(WordBank.all.filter { lengths.contains($0.word.count) })
        let items = pool.prefix(5).map { entry -> ScrambleRound.Item in
            let word = Array(entry.word)
            var mixed = word
            var tries = 0
            repeat { rng.shuffle(&mixed); tries += 1 } while mixed == word && tries < 20
            return .init(answer: entry.word, letters: mixed.map(String.init), clue: entry.clue)
        }
        return ScrambleRound(items: Array(items))
    }
}
