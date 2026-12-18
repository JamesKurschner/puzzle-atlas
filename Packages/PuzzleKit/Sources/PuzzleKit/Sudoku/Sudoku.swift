import Foundation

/// Classic 9×9 number-place puzzle. Values are 1...9, 0 = empty.
public struct Sudoku: Codable, Hashable, Sendable {
    public let givens: [Int]    // 81 cells
    public let solution: [Int]  // 81 cells

    public static func index(_ r: Int, _ c: Int) -> Int { r * 9 + c }

    public func isGiven(_ i: Int) -> Bool { givens[i] != 0 }

    /// Indices of cells sharing a row, column or box with `i` (excluding `i`).
    public static func peers(of i: Int) -> [Int] { peerTable[i] }

    static let peerTable: [[Int]] = (0..<81).map { i in
        let r = i / 9, c = i % 9, br = r / 3 * 3, bc = c / 3 * 3
        var s = Set<Int>()
        for k in 0..<9 {
            s.insert(index(r, k)); s.insert(index(k, c))
            s.insert(index(br + k / 3, bc + k % 3))
        }
        s.remove(i)
        return s.sorted()
    }
}

public enum SudokuGenerator {
    public static func generate(seed: UInt64, difficulty: Difficulty) -> Sudoku {
        var rng = SeededRandom(seed: seed)
        var full = [Int](repeating: 0, count: 81)
        _ = fill(&full, rng: &rng)

        let targetClues: Int = switch difficulty {
        case .easy: 40
        case .medium: 32
        case .hard: 26
        }

        var puzzle = full
        var clues = 81
        for i in rng.shuffled(Array(0..<81)) {
            if clues <= targetClues { break }
            let saved = puzzle[i]
            puzzle[i] = 0
            var copy = puzzle
            if SudokuSolver.countSolutions(&copy, limit: 2) == 1 {
                clues -= 1
            } else {
                puzzle[i] = saved
            }
        }
        return Sudoku(givens: puzzle, solution: full)
    }

    private static func fill(_ g: inout [Int], rng: inout SeededRandom) -> Bool {
        guard let i = g.firstIndex(of: 0) else { return true }
        for v in rng.shuffled(Array(1...9)) where SudokuSolver.canPlace(g, i, v) {
            g[i] = v
            if fill(&g, rng: &rng) { return true }
            g[i] = 0
        }
        return false
    }
}

public enum SudokuSolver {
    public static func canPlace(_ g: [Int], _ i: Int, _ v: Int) -> Bool {
        for p in Sudoku.peers(of: i) where g[p] == v { return false }
        return true
    }

    /// Counts solutions up to `limit` (most-constrained-cell-first backtracking).
    public static func countSolutions(_ g: inout [Int], limit: Int) -> Int {
        var bestIndex = -1
        var bestOptions: [Int] = []
        for i in 0..<81 where g[i] == 0 {
            let opts = (1...9).filter { canPlace(g, i, $0) }
            if opts.isEmpty { return 0 }
            if bestIndex == -1 || opts.count < bestOptions.count {
                bestIndex = i; bestOptions = opts
                if opts.count == 1 { break }
            }
        }
        if bestIndex == -1 { return 1 }
        var total = 0
        for v in bestOptions {
            g[bestIndex] = v
            total += countSolutions(&g, limit: limit - total)
            g[bestIndex] = 0
            if total >= limit { break }
        }
        return total
    }
}
