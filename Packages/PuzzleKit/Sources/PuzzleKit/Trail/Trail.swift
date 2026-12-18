import Foundation

/// Fill the grid with 1…N so each number touches the next (including diagonally).
public struct TrailPuzzle: Codable, Hashable, Sendable {
    public let rows: Int
    public let cols: Int
    public let givens: [Int]     // 0 = empty
    public let solution: [Int]

    public var count: Int { rows * cols }

    /// Accepts any valid trail, not only the stored one.
    public func isSolved(_ values: [Int]) -> Bool {
        guard values.count == count, Set(values) == Set(1...count) else { return false }
        for i in 0..<count where givens[i] != 0 && givens[i] != values[i] { return false }
        var pos = [Int](repeating: 0, count: count + 1)
        for (i, v) in values.enumerated() { pos[v] = i }
        for v in 1..<count {
            let a = pos[v], b = pos[v + 1]
            if abs(a / cols - b / cols) > 1 || abs(a % cols - b % cols) > 1 { return false }
        }
        return true
    }
}

public enum TrailGenerator {
    public static func generate(seed: UInt64, difficulty: Difficulty) -> TrailPuzzle {
        var rng = SeededRandom(seed: seed)
        let (rows, cols, keep): (Int, Int, Double) = switch difficulty {
        case .easy: (5, 5, 0.45)
        case .medium: (6, 6, 0.35)
        case .hard: (7, 7, 0.28)
        }
        let n = rows * cols
        while true {
            guard let path = randomPath(rows, cols, rng: &rng) else { continue }
            var solution = [Int](repeating: 0, count: n)
            for (k, cell) in path.enumerated() { solution[cell] = k + 1 }
            // Always show 1 and N, plus a spread of others.
            var givens = [Int](repeating: 0, count: n)
            for i in 0..<n where solution[i] == 1 || solution[i] == n || rng.chance(keep) { givens[i] = solution[i] }
            return TrailPuzzle(rows: rows, cols: cols, givens: givens, solution: solution)
        }
    }

    /// Random Hamiltonian path using Warnsdorff's rule (fewest onward moves first).
    static func randomPath(_ rows: Int, _ cols: Int, rng: inout SeededRandom) -> [Int]? {
        let n = rows * cols
        var visited = [Bool](repeating: false, count: n)
        func neighbors(_ i: Int) -> [Int] {
            var out: [Int] = []
            for dr in -1...1 { for dc in -1...1 where dr != 0 || dc != 0 {
                let r = i / cols + dr, c = i % cols + dc
                if r >= 0, r < rows, c >= 0, c < cols { out.append(r * cols + c) }
            } }
            return out
        }
        var cur = rng.int(n)
        var path = [cur]
        visited[cur] = true
        while path.count < n {
            let options = neighbors(cur).filter { !visited[$0] }
            guard !options.isEmpty else { return nil }
            let degree = { (i: Int) in neighbors(i).filter { !visited[$0] && $0 != i }.count }
            let best = options.map(degree).min()!
            let choices = options.filter { degree($0) == best }
            cur = choices[rng.int(choices.count)]
            visited[cur] = true
            path.append(cur)
        }
        return path
    }
}
