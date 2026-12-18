import Foundation

/// Memory match: flip two cards at a time and find every pair.
public struct PairsDeck: Codable, Hashable, Sendable {
    public let rows: Int
    public let cols: Int
    /// Symbol index for each card position; each value appears exactly twice.
    public let cards: [Int]
}

public enum PairsGenerator {
    /// Number of distinct symbols the app must supply.
    public static let symbolCount = 24

    public static func generate(seed: UInt64, difficulty: Difficulty) -> PairsDeck {
        var rng = SeededRandom(seed: seed)
        let (rows, cols): (Int, Int) = switch difficulty {
        case .easy: (4, 3)
        case .medium: (4, 4)
        case .hard: (6, 4)
        }
        let pairs = rows * cols / 2
        let symbols = Array(rng.shuffled(Array(0..<symbolCount)).prefix(pairs))
        return PairsDeck(rows: rows, cols: cols, cards: rng.shuffled(symbols + symbols))
    }
}
