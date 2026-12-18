import Foundation

/// Picture-logic puzzle: shade cells so each row/column matches its run clues.
public struct Nonogram: Codable, Hashable, Sendable {
    public let size: Int
    public let solution: [[Bool]]
    public let rowClues: [[Int]]
    public let colClues: [[Int]]

    public init(solution: [[Bool]]) {
        self.size = solution.count
        self.solution = solution
        self.rowClues = solution.map(Nonogram.runs)
        self.colClues = (0..<solution.count).map { c in Nonogram.runs(solution.map { $0[c] }) }
    }

    public static func runs(_ line: [Bool]) -> [Int] {
        var out: [Int] = []
        var n = 0
        for v in line {
            if v { n += 1 } else if n > 0 { out.append(n); n = 0 }
        }
        if n > 0 { out.append(n) }
        return out.isEmpty ? [0] : out
    }

    /// True when the player's filled cells satisfy every clue (any valid picture counts).
    public func isSolved(by filled: [[Bool]]) -> Bool {
        guard filled.count == size else { return false }
        for r in 0..<size where Nonogram.runs(filled[r]) != rowClues[r] { return false }
        for c in 0..<size where Nonogram.runs(filled.map { $0[c] }) != colClues[c] { return false }
        return true
    }
}

public enum NonogramGenerator {
    public static func size(for d: Difficulty) -> Int {
        switch d { case .easy: 5; case .medium: 8; case .hard: 10 }
    }

    /// Generates random pictures until one is solvable by pure line logic,
    /// which guarantees a unique solution that needs no guessing.
    public static func generate(seed: UInt64, difficulty: Difficulty) -> Nonogram {
        var rng = SeededRandom(seed: seed)
        let n = size(for: difficulty)
        for _ in 0..<500 {
            let density = 0.5 + rng.double() * 0.15
            let pic = (0..<n).map { _ in (0..<n).map { _ in rng.chance(density) } }
            let puzzle = Nonogram(solution: pic)
            if NonogramSolver.solveByLines(puzzle) != nil { return puzzle }
        }
        // Practically unreachable; a full grid is always line-solvable.
        return Nonogram(solution: Array(repeating: Array(repeating: true, count: n), count: n))
    }
}

public enum NonogramSolver {
    /// nil = unknown, true = filled, false = empty.
    public typealias Cell = Bool?

    public static func solveByLines(_ p: Nonogram) -> [[Bool]]? {
        let n = p.size
        var grid = Array(repeating: Array<Cell>(repeating: nil, count: n), count: n)
        var changed = true
        while changed {
            changed = false
            for r in 0..<n {
                guard let line = solveLine(grid[r], clues: p.rowClues[r]) else { return nil }
                if line != grid[r] { grid[r] = line; changed = true }
            }
            for c in 0..<n {
                let col = grid.map { $0[c] }
                guard let line = solveLine(col, clues: p.colClues[c]) else { return nil }
                if line != col {
                    for r in 0..<n { grid[r][c] = line[r] }
                    changed = true
                }
            }
        }
        if grid.joined().contains(where: { $0 == nil }) { return nil }
        return grid.map { $0.map { $0! } }
    }

    /// Intersects all arrangements of `clues` consistent with known cells.
    static func solveLine(_ line: [Cell], clues: [Int]) -> [Cell]? {
        let n = line.count
        let blocks = clues == [0] ? [] : clues
        var mustFill = Array(repeating: true, count: n)
        var mustEmpty = Array(repeating: true, count: n)
        var any = false
        var current = Array(repeating: false, count: n)

        func place(_ b: Int, _ pos: Int) {
            if b == blocks.count {
                for i in pos..<n where line[i] == true { return }
                any = true
                for i in 0..<n {
                    if current[i] { mustEmpty[i] = false } else { mustFill[i] = false }
                }
                return
            }
            let len = blocks[b]
            let remaining = blocks[(b + 1)...].reduce(0, +) + (blocks.count - b - 1)
            var start = pos
            while start + len + remaining <= n {
                // Cells between pos and start are empty: none may be known-filled.
                if start > pos, line[start - 1] == true { break }
                var ok = true
                for i in start..<(start + len) where line[i] == false { ok = false; break }
                if ok, start + len < n, line[start + len] == true { ok = false }
                if ok {
                    for i in start..<(start + len) { current[i] = true }
                    place(b + 1, min(n, start + len + 1))
                    for i in start..<(start + len) { current[i] = false }
                }
                start += 1
            }
        }
        place(0, 0)
        guard any else { return nil }
        return (0..<n).map { mustFill[$0] ? true : (mustEmpty[$0] ? false : line[$0]) }
    }
}
