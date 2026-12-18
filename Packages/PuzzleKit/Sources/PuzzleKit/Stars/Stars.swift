import Foundation

/// Place one star in every row, column and colored region. Stars may not touch, not even diagonally.
public struct StarsPuzzle: Codable, Hashable, Sendable {
    public let size: Int
    public let regions: [Int]      // region id per cell, row-major
    public let solution: [Int]     // column of the star in each row

    public func region(_ r: Int, _ c: Int) -> Int { regions[r * size + c] }

    /// True if `stars` (set of row-major indices) satisfies every rule.
    public func isSolved(_ stars: Set<Int>) -> Bool {
        guard stars.count == size else { return false }
        var rows = Set<Int>(), cols = Set<Int>(), regs = Set<Int>()
        for i in stars {
            rows.insert(i / size); cols.insert(i % size); regs.insert(regions[i])
            for j in stars where j != i && abs(j / size - i / size) <= 1 && abs(j % size - i % size) <= 1 { return false }
        }
        return rows.count == size && cols.count == size && regs.count == size
    }
}

public enum StarsGenerator {
    public static func size(for d: Difficulty) -> Int {
        switch d { case .easy: 5; case .medium: 7; case .hard: 9 }
    }

    public static func generate(seed: UInt64, difficulty: Difficulty) -> StarsPuzzle {
        var rng = SeededRandom(seed: seed)
        let n = size(for: difficulty)
        while true {
            guard let cols = randomPlacement(n, rng: &rng) else { continue }
            let regions = growRegions(n, stars: cols, rng: &rng)
            let p = StarsPuzzle(size: n, regions: regions, solution: cols)
            if StarsSolver.count(p, limit: 2) == 1 { return p }
        }
    }

    /// Random non-touching permutation (one star per row and column).
    static func randomPlacement(_ n: Int, rng: inout SeededRandom) -> [Int]? {
        var cols: [Int] = []
        func place(_ r: Int) -> Bool {
            if r == n { return true }
            for c in rng.shuffled(Array(0..<n)) where !cols.contains(c) && (r == 0 || abs(cols[r - 1] - c) > 1) {
                cols.append(c)
                if place(r + 1) { return true }
                cols.removeLast()
            }
            return false
        }
        return place(0) ? cols : nil
    }

    /// Grows one region from each star by random flood fill until the grid is covered.
    static func growRegions(_ n: Int, stars: [Int], rng: inout SeededRandom) -> [Int] {
        var region = [Int](repeating: -1, count: n * n)
        var frontier: [Int] = []
        for (r, c) in stars.enumerated() { region[r * n + c] = r; frontier.append(r * n + c) }
        while let _ = region.firstIndex(of: -1) {
            let k = rng.int(frontier.count)
            let cell = frontier[k]
            let r = cell / n, c = cell % n
            let options = [(r - 1, c), (r + 1, c), (r, c - 1), (r, c + 1)]
                .filter { $0.0 >= 0 && $0.0 < n && $0.1 >= 0 && $0.1 < n && region[$0.0 * n + $0.1] == -1 }
            if let (nr, nc) = rng.pick(options) {
                region[nr * n + nc] = region[cell]
                frontier.append(nr * n + nc)
            } else {
                frontier.remove(at: k)
            }
        }
        return region
    }
}

public enum StarsSolver {
    public static func count(_ p: StarsPuzzle, limit: Int) -> Int {
        let n = p.size
        var cols: [Int] = []
        var usedCols = Set<Int>(), usedRegs = Set<Int>()
        var found = 0
        func go(_ r: Int) {
            if found >= limit { return }
            if r == n { found += 1; return }
            for c in 0..<n where !usedCols.contains(c) && !usedRegs.contains(p.region(r, c)) && (r == 0 || abs(cols[r - 1] - c) > 1) {
                cols.append(c); usedCols.insert(c); usedRegs.insert(p.region(r, c))
                go(r + 1)
                cols.removeLast(); usedCols.remove(c); usedRegs.remove(p.region(r, c))
            }
        }
        go(0)
        return found
    }
}
