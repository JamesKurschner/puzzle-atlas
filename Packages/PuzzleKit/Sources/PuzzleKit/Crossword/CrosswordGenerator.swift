import Foundation

/// Builds free-form ("criss-cross") crosswords from the word bank.
///
/// Words are placed one at a time so every new word crosses at least one
/// existing word, and no two words touch side by side unless they cross.
/// Several attempts are made and the most compact, best-connected grid wins.
public struct CrosswordGenerator {
    public struct Settings: Sendable {
        public var targetWords: Int
        public var maxSize: Int
        public var minLength: Int
        public var maxLength: Int
        public var attempts: Int

        public static func forDifficulty(_ d: Difficulty) -> Settings {
            switch d {
            case .easy: Settings(targetWords: 8, maxSize: 9, minLength: 3, maxLength: 6, attempts: 30)
            case .medium: Settings(targetWords: 12, maxSize: 11, minLength: 3, maxLength: 8, attempts: 30)
            case .hard: Settings(targetWords: 16, maxSize: 13, minLength: 4, maxLength: 9, attempts: 30)
            }
        }
    }

    public let words: [WordEntry]

    public init(words: [WordEntry] = WordBank.all) {
        self.words = words
    }

    public func generate(seed: UInt64, difficulty: Difficulty) -> Crossword {
        generate(seed: seed, settings: .forDifficulty(difficulty))
    }

    public func generate(seed: UInt64, settings: Settings) -> Crossword {
        var rng = SeededRandom(seed: seed)
        let pool = words.filter { (settings.minLength...settings.maxLength).contains($0.word.count) }
        var best: Board?
        var bestScore = -Double.infinity
        for _ in 0..<settings.attempts {
            guard let board = attempt(pool: pool, settings: settings, rng: &rng) else { continue }
            let score = board.score
            if score > bestScore {
                bestScore = score
                best = board
            }
            if board.placed.count >= settings.targetWords && board.width <= settings.maxSize - 1 && board.height <= settings.maxSize - 1 {
                break
            }
        }
        return (best ?? Board.fallback(pool: pool)).finalize()
    }

    private func attempt(pool: [WordEntry], settings: Settings, rng: inout SeededRandom) -> Board? {
        var candidates = rng.shuffled(pool)
        guard let firstIndex = candidates.firstIndex(where: { $0.word.count >= min(5, settings.maxLength) }) else { return nil }
        let first = candidates.remove(at: firstIndex)
        var board = Board(maxSize: settings.maxSize)
        board.place(first, at: GridPoint(0, 0), axis: rng.chance(0.5) ? .across : .down)

        var misses = 0
        for entry in candidates {
            if board.placed.count >= settings.targetWords || misses > 300 { break }
            let options = board.placements(for: entry.word)
            guard !options.isEmpty else { misses += 1; continue }
            // Prefer more crossings; break ties randomly to vary layouts.
            let maxCross = options.map(\.crossings).max() ?? 1
            let top = options.filter { $0.crossings == maxCross }
            let choice = top[rng.int(top.count)]
            board.place(entry, at: choice.start, axis: choice.axis)
        }
        return board.placed.count >= 3 ? board : nil
    }
}

// MARK: - Board (sparse, unbounded during construction)

private struct Board {
    struct Placement { let start: GridPoint; let axis: WordAxis; let crossings: Int }
    struct Placed { let entry: WordEntry; let start: GridPoint; let axis: WordAxis }

    let maxSize: Int
    var letters: [GridPoint: Character] = [:]
    var usage: [GridPoint: Set<WordAxis>] = [:]
    var placed: [Placed] = []
    var minR = 0, maxR = 0, minC = 0, maxC = 0

    init(maxSize: Int) { self.maxSize = maxSize }

    var width: Int { placed.isEmpty ? 0 : maxC - minC + 1 }
    var height: Int { placed.isEmpty ? 0 : maxR - minR + 1 }
    var crossingCount: Int { usage.values.filter { $0.count == 2 }.count }

    var score: Double {
        let area = Double(max(1, width * height))
        let density = Double(letters.count) / area
        let squareness = Double(min(width, height)) / Double(max(1, max(width, height)))
        return Double(placed.count) * 10 + Double(crossingCount) * 3 + density * 20 + squareness * 5
    }

    mutating func place(_ entry: WordEntry, at start: GridPoint, axis: WordAxis) {
        let d = axis.delta
        for (i, ch) in entry.word.enumerated() {
            let p = GridPoint(start.row + d.dr * i, start.col + d.dc * i)
            letters[p] = ch
            usage[p, default: []].insert(axis)
            if placed.isEmpty && i == 0 {
                minR = p.row; maxR = p.row; minC = p.col; maxC = p.col
            }
            minR = min(minR, p.row); maxR = max(maxR, p.row)
            minC = min(minC, p.col); maxC = max(maxC, p.col)
        }
        placed.append(Placed(entry: entry, start: start, axis: axis))
    }

    func placements(for word: String) -> [Placement] {
        if placed.contains(where: { $0.entry.word == word }) { return [] }
        let chars = Array(word)
        var result: [Placement] = []
        for (p, ch) in letters {
            let used = usage[p] ?? []
            for (i, wc) in chars.enumerated() where wc == ch {
                for axis in [WordAxis.across, .down] where !used.contains(axis) {
                    let d = axis.delta
                    let start = GridPoint(p.row - d.dr * i, p.col - d.dc * i)
                    if let crossings = fits(chars, at: start, axis: axis) {
                        result.append(Placement(start: start, axis: axis, crossings: crossings))
                    }
                }
            }
        }
        // Dictionary order varies between launches; sort so a seed always gives the same puzzle.
        return result.sorted {
            ($0.start.row, $0.start.col, $0.axis == .across ? 0 : 1) < ($1.start.row, $1.start.col, $1.axis == .across ? 0 : 1)
        }
    }

    /// Returns the number of crossings if the word can go here, else nil.
    func fits(_ chars: [Character], at start: GridPoint, axis: WordAxis) -> Int? {
        let d = axis.delta
        let n = chars.count
        // Bounding box limit.
        let endR = start.row + d.dr * (n - 1), endC = start.col + d.dc * (n - 1)
        let nMinR = min(minR, start.row), nMaxR = max(maxR, endR)
        let nMinC = min(minC, start.col), nMaxC = max(maxC, endC)
        if nMaxR - nMinR + 1 > maxSize || nMaxC - nMinC + 1 > maxSize { return nil }

        // Squares just before and after must be empty.
        let before = GridPoint(start.row - d.dr, start.col - d.dc)
        let after = GridPoint(endR + d.dr, endC + d.dc)
        if letters[before] != nil || letters[after] != nil { return nil }

        var crossings = 0
        let side = axis.other.delta
        for i in 0..<n {
            let p = GridPoint(start.row + d.dr * i, start.col + d.dc * i)
            if let existing = letters[p] {
                if existing != chars[i] { return nil }
                if usage[p]?.contains(axis) == true { return nil }
                crossings += 1
            } else {
                // Empty square: neighbours on either side must be empty too.
                let a = GridPoint(p.row + side.dr, p.col + side.dc)
                let b = GridPoint(p.row - side.dr, p.col - side.dc)
                if letters[a] != nil || letters[b] != nil { return nil }
            }
        }
        // A new word must cross something, and can't be entirely overlapping.
        if crossings == 0 || crossings == n { return nil }
        return crossings
    }

    static func fallback(pool: [WordEntry]) -> Board {
        var b = Board(maxSize: 15)
        if let first = pool.first { b.place(first, at: GridPoint(0, 0), axis: .across) }
        return b
    }

    func finalize() -> Crossword {
        let rows = height, cols = width
        var grid = Array(repeating: Array<Character?>(repeating: nil, count: cols), count: rows)
        for (p, ch) in letters { grid[p.row - minR][p.col - minC] = ch }

        // Standard numbering: scan row-major, number every square that starts a word.
        let starts = Dictionary(grouping: placed) { GridPoint($0.start.row - minR, $0.start.col - minC) }
        var number = 0
        var clues: [CrosswordClue] = []
        for r in 0..<rows {
            for c in 0..<cols {
                let p = GridPoint(r, c)
                guard let here = starts[p] else { continue }
                number += 1
                for w in here {
                    clues.append(CrosswordClue(number: number, axis: w.axis, start: p, answer: w.entry.word, clue: w.entry.clue))
                }
            }
        }
        return Crossword(rows: rows, cols: cols, solution: grid, clues: clues)
    }
}
