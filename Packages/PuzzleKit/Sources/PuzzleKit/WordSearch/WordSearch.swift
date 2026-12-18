import Foundation

public struct WordSearchWord: Identifiable, Hashable, Codable, Sendable {
    public var id: String { word }
    public let word: String
    public let start: GridPoint
    public let dr: Int
    public let dc: Int

    public var cells: [GridPoint] {
        (0..<word.count).map { GridPoint(start.row + dr * $0, start.col + dc * $0) }
    }
}

public struct WordSearch: Codable, Hashable, Sendable {
    public let size: Int
    public let theme: String
    public let grid: [[String]]   // single uppercase letters
    public let words: [WordSearchWord]

    /// Returns the word whose cells exactly match a straight-line selection (either direction).
    public func match(from a: GridPoint, to b: GridPoint) -> WordSearchWord? {
        words.first { w in
            let cells = w.cells
            return (cells.first == a && cells.last == b) || (cells.first == b && cells.last == a)
        }
    }

    /// Cells on the straight line from a to b, or nil if not horizontal/vertical/diagonal.
    public static func line(from a: GridPoint, to b: GridPoint) -> [GridPoint]? {
        let dr = b.row - a.row, dc = b.col - a.col
        guard dr == 0 || dc == 0 || abs(dr) == abs(dc) else { return nil }
        let steps = max(abs(dr), abs(dc))
        let sr = dr.signum(), sc = dc.signum()
        return (0...steps).map { GridPoint(a.row + sr * $0, a.col + sc * $0) }
    }
}

public enum WordSearchGenerator {
    public static func generate(seed: UInt64, difficulty: Difficulty, theme: String? = nil) -> WordSearch {
        var rng = SeededRandom(seed: seed)
        let themes = WordBank.themes
        let chosenTheme = theme ?? rng.pick(themes) ?? "Animals"

        let (size, count, dirs): (Int, Int, [(Int, Int)]) = {
            let easy = [(0, 1), (1, 0)]
            let medium = easy + [(1, 1), (-1, 1)]
            let hard = medium + [(0, -1), (-1, 0), (-1, -1), (1, -1)]
            switch difficulty {
            case .easy: return (8, 6, easy)
            case .medium: return (10, 9, medium)
            case .hard: return (12, 12, hard)
            }
        }()

        let pool = rng.shuffled(WordBank.entries(in: chosenTheme).map(\.word).filter { $0.count <= size })
        var grid = Array(repeating: Array<Character?>(repeating: nil, count: size), count: size)
        var placed: [WordSearchWord] = []

        for word in pool where placed.count < count {
            let chars = Array(word)
            var spots: [(GridPoint, Int, Int)] = []
            for (dr, dc) in dirs {
                for r in 0..<size {
                    for c in 0..<size {
                        let er = r + dr * (chars.count - 1), ec = c + dc * (chars.count - 1)
                        guard er >= 0, er < size, ec >= 0, ec < size else { continue }
                        var ok = true
                        for i in 0..<chars.count {
                            let cell = grid[r + dr * i][c + dc * i]
                            if cell != nil && cell != chars[i] { ok = false; break }
                        }
                        if ok { spots.append((GridPoint(r, c), dr, dc)) }
                    }
                }
            }
            guard let (start, dr, dc) = rng.pick(spots) else { continue }
            for i in 0..<chars.count { grid[start.row + dr * i][start.col + dc * i] = chars[i] }
            placed.append(WordSearchWord(word: word, start: start, dr: dr, dc: dc))
        }

        let alphabet = Array("ABCDEFGHIJKLMNOPRSTUWY") // skip rare letters so fillers look natural
        let letters = grid.map { row in row.map { String($0 ?? alphabet[rng.int(alphabet.count)]) } }
        return WordSearch(size: size, theme: chosenTheme, grid: letters, words: placed.sorted { $0.word < $1.word })
    }
}
