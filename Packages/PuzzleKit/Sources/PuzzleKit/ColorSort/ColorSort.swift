import Foundation

/// Sort colored balls so each tube holds one color. You may move the top ball (or run of
/// same-colored top balls) onto an empty tube or onto a ball of the same color with room.
public struct ColorSortState: Codable, Hashable, Sendable {
    public let capacity: Int
    public var tubes: [[Int]]   // bottom -> top, values are color indices

    public init(capacity: Int, tubes: [[Int]]) {
        self.capacity = capacity
        self.tubes = tubes
    }

    public var isSolved: Bool {
        tubes.allSatisfy { $0.isEmpty || ($0.count == capacity && Set($0).count == 1) }
    }

    public func canMove(from a: Int, to b: Int) -> Bool {
        guard a != b, let top = tubes[a].last, tubes[b].count < capacity else { return false }
        return tubes[b].last.map { $0 == top } ?? true
    }

    /// Moves as many matching top balls as fit. Returns the number moved.
    @discardableResult
    public mutating func move(from a: Int, to b: Int) -> Int {
        var moved = 0
        while canMove(from: a, to: b) {
            let ball = tubes[a].removeLast()
            tubes[b].append(ball)
            moved += 1
            if tubes[a].last != ball { break }
        }
        return moved
    }
}

public enum ColorSortGenerator {
    public static func generate(seed: UInt64, difficulty: Difficulty) -> ColorSortState {
        var rng = SeededRandom(seed: seed)
        let colors: Int = switch difficulty { case .easy: 4; case .medium: 6; case .hard: 8 }
        let capacity = 4
        for _ in 0..<200 {
            var balls = (0..<colors).flatMap { Array(repeating: $0, count: capacity) }
            rng.shuffle(&balls)
            var tubes = stride(from: 0, to: balls.count, by: capacity).map { Array(balls[$0..<($0 + capacity)]) }
            tubes += [[], []]
            let state = ColorSortState(capacity: capacity, tubes: tubes)
            if state.isSolved { continue }
            if ColorSortSolver.solve(state, nodeLimit: 60_000) != nil { return state }
        }
        // Fallback: an easy, certainly solvable layout.
        var tubes = (0..<colors).map { Array(repeating: $0, count: capacity) }
        tubes[0][3] = 1; tubes[1][3] = 0
        return ColorSortState(capacity: capacity, tubes: tubes + [[], []])
    }
}

public enum ColorSortSolver {
    /// Depth-first search with memo. Returns a list of (from, to) moves, or nil.
    public static func solve(_ start: ColorSortState, nodeLimit: Int) -> [(Int, Int)]? {
        var seen = Set<[[Int]]>()
        var path: [(Int, Int)] = []
        var nodes = 0

        func key(_ s: ColorSortState) -> [[Int]] { s.tubes.sorted { $0.lexicographicallyPrecedes($1) } }

        func dfs(_ s: ColorSortState) -> Bool {
            if s.isSolved { return true }
            nodes += 1
            if nodes > nodeLimit { return false }
            guard seen.insert(key(s)).inserted else { return false }
            for a in s.tubes.indices {
                // Don't break up a finished tube.
                let ta = s.tubes[a]
                if ta.isEmpty || (ta.count == s.capacity && Set(ta).count == 1) { continue }
                for b in s.tubes.indices where s.canMove(from: a, to: b) {
                    // Moving a single-color tube into an empty tube is pointless.
                    if s.tubes[b].isEmpty && Set(ta).count == 1 { continue }
                    var next = s
                    next.move(from: a, to: b)
                    path.append((a, b))
                    if dfs(next) { return true }
                    path.removeLast()
                }
            }
            return false
        }
        return dfs(start) ? path : nil
    }
}
