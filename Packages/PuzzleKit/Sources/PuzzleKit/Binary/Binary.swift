import Foundation

/// Binary grid: fill with 0s and 1s so that each row and column has equal counts,
/// no three identical digits sit next to each other, and no two rows (or columns) match.
public struct BinaryPuzzle: Codable, Hashable, Sendable {
    public let size: Int
    public let givens: [Int]     // -1 = empty, else 0/1 (row-major)
    public let solution: [Int]

    /// Checks a fully filled grid against the rules.
    public static func isValid(_ g: [Int], size n: Int) -> Bool {
        guard g.count == n * n, !g.contains(-1) else { return false }
        var rows = Set<[Int]>(), cols = Set<[Int]>()
        for i in 0..<n {
            let row = Array(g[(i * n)..<(i * n + n)])
            let col = (0..<n).map { g[$0 * n + i] }
            for line in [row, col] {
                if line.filter({ $0 == 1 }).count != n / 2 { return false }
                for k in 2..<n where line[k] == line[k - 1] && line[k] == line[k - 2] { return false }
            }
            rows.insert(row); cols.insert(col)
        }
        return rows.count == n && cols.count == n
    }
}

public enum BinaryGenerator {
    public static func size(for d: Difficulty) -> Int {
        switch d { case .easy: 6; case .medium: 8; case .hard: 10 }
    }

    public static func generate(seed: UInt64, difficulty: Difficulty) -> BinaryPuzzle {
        var rng = SeededRandom(seed: seed)
        let n = size(for: difficulty)
        var full = [Int](repeating: -1, count: n * n)
        _ = BinarySolver.search(&full, n: n, limit: 1, rng: &rng)
        var puzzle = full
        for i in rng.shuffled(Array(0..<(n * n))) {
            let saved = puzzle[i]
            puzzle[i] = -1
            var copy = puzzle
            var dummy = SeededRandom(seed: 0)
            if BinarySolver.search(&copy, n: n, limit: 2, rng: &dummy, randomize: false) != 1 {
                puzzle[i] = saved
            }
        }
        return BinaryPuzzle(size: n, givens: puzzle, solution: full)
    }
}

public enum BinarySolver {
    /// Counts solutions up to `limit`. When it finds the first one and limit == 1, `g` holds it.
    static func search(_ g: inout [Int], n: Int, limit: Int, rng: inout SeededRandom, randomize: Bool = true) -> Int {
        // Propagate forced cells first (keeps the search tiny).
        var forced: [Int] = []
        var keep = false   // keep the filled grid only when generating (limit 1) and a solution was found
        defer { if !keep { for i in forced { g[i] = -1 } } }
        var progress = true
        while progress {
            progress = false
            for i in 0..<(n * n) where g[i] == -1 {
                let ok0 = canPlace(g, n, i, 0), ok1 = canPlace(g, n, i, 1)
                if !ok0 && !ok1 { return 0 }
                if ok0 != ok1 {
                    g[i] = ok0 ? 0 : 1
                    forced.append(i)
                    progress = true
                }
            }
        }
        guard let i = g.firstIndex(of: -1) else { keep = limit == 1; return 1 }
        var total = 0
        let order = randomize && rng.chance(0.5) ? [1, 0] : [0, 1]
        for v in order where canPlace(g, n, i, v) {
            g[i] = v
            total += search(&g, n: n, limit: limit - total, rng: &rng, randomize: randomize)
            if total >= limit {
                if limit == 1 { keep = true; return total }   // keep the filled grid
                g[i] = -1
                return total
            }
            g[i] = -1
        }
        return total
    }

    static func canPlace(_ g: [Int], _ n: Int, _ i: Int, _ v: Int) -> Bool {
        let r = i / n, c = i % n
        func at(_ rr: Int, _ cc: Int) -> Int { (rr == r && cc == c) ? v : g[rr * n + cc] }
        // No three in a row (check every window containing the cell).
        for k in -2...0 {
            let c0 = c + k
            if c0 >= 0, c0 + 2 < n, at(r, c0) == v, at(r, c0 + 1) == v, at(r, c0 + 2) == v { return false }
            let r0 = r + k
            if r0 >= 0, r0 + 2 < n, at(r0, c) == v, at(r0 + 1, c) == v, at(r0 + 2, c) == v { return false }
        }
        // Count limits.
        var rowCount = 0, colCount = 0, rowFilled = 0, colFilled = 0
        for k in 0..<n {
            let a = at(r, k), b = at(k, c)
            if a == v { rowCount += 1 }; if a != -1 { rowFilled += 1 }
            if b == v { colCount += 1 }; if b != -1 { colFilled += 1 }
        }
        if rowCount > n / 2 || colCount > n / 2 { return false }
        // Completed line must differ from every other completed line.
        if rowFilled == n {
            let row = (0..<n).map { at(r, $0) }
            for rr in 0..<n where rr != r {
                let other = (0..<n).map { at(rr, $0) }
                if other == row { return false }
            }
        }
        if colFilled == n {
            let col = (0..<n).map { at($0, c) }
            for cc in 0..<n where cc != c {
                let other = (0..<n).map { at($0, cc) }
                if other == col { return false }
            }
        }
        return true
    }
}
