import Foundation

/// A perfect maze (exactly one path between any two cells).
public struct Maze: Codable, Hashable, Sendable {
    public enum Direction: Int, CaseIterable, Codable, Sendable {
        case up = 1, right = 2, down = 4, left = 8
        public var delta: (dr: Int, dc: Int) {
            switch self { case .up: (-1, 0); case .right: (0, 1); case .down: (1, 0); case .left: (0, -1) }
        }
        public var opposite: Direction {
            switch self { case .up: .down; case .right: .left; case .down: .up; case .left: .right }
        }
    }

    public let rows: Int
    public let cols: Int
    /// Bitmask of open sides for each cell (row-major).
    public let open: [Int]
    public var start: GridPoint { GridPoint(0, 0) }
    public var goal: GridPoint { GridPoint(rows - 1, cols - 1) }

    public func canMove(from p: GridPoint, _ d: Direction) -> Bool {
        open[p.row * cols + p.col] & d.rawValue != 0
    }

    /// Moves as far as possible until a junction or dead end (handy for swipes).
    public func run(from p: GridPoint, _ d: Direction) -> GridPoint {
        var cur = p
        while canMove(from: cur, d) {
            cur = GridPoint(cur.row + d.delta.dr, cur.col + d.delta.dc)
            if cur == goal { break }
            let exits = Direction.allCases.filter { canMove(from: cur, $0) }.count
            if exits != 2 || !canMove(from: cur, d) { break }
        }
        return cur
    }

    /// Shortest path from start to goal (BFS), used for hints.
    public func solution(from p: GridPoint? = nil) -> [GridPoint] {
        let from = p ?? start
        var prev: [GridPoint: GridPoint] = [:]
        var queue = [from]
        var seen: Set<GridPoint> = [from]
        var i = 0
        while i < queue.count {
            let cur = queue[i]; i += 1
            if cur == goal { break }
            for d in Direction.allCases where canMove(from: cur, d) {
                let n = GridPoint(cur.row + d.delta.dr, cur.col + d.delta.dc)
                if seen.insert(n).inserted { prev[n] = cur; queue.append(n) }
            }
        }
        var path = [goal]
        while let p = prev[path.last!] { path.append(p) }
        return path.reversed()
    }
}

public enum MazeGenerator {
    public static func generate(seed: UInt64, difficulty: Difficulty) -> Maze {
        var rng = SeededRandom(seed: seed)
        let (rows, cols): (Int, Int) = switch difficulty {
        case .easy: (10, 8)
        case .medium: (16, 12)
        case .hard: (22, 16)
        }
        var open = [Int](repeating: 0, count: rows * cols)
        var visited = [Bool](repeating: false, count: rows * cols)
        var stack = [GridPoint(0, 0)]
        visited[0] = true
        // Iterative recursive-backtracker: long winding corridors.
        while let cur = stack.last {
            let options = Maze.Direction.allCases.filter { d in
                let r = cur.row + d.delta.dr, c = cur.col + d.delta.dc
                return r >= 0 && r < rows && c >= 0 && c < cols && !visited[r * cols + c]
            }
            guard let d = rng.pick(options) else { stack.removeLast(); continue }
            let next = GridPoint(cur.row + d.delta.dr, cur.col + d.delta.dc)
            open[cur.row * cols + cur.col] |= d.rawValue
            open[next.row * cols + next.col] |= d.opposite.rawValue
            visited[next.row * cols + next.col] = true
            stack.append(next)
        }
        return Maze(rows: rows, cols: cols, open: open)
    }
}
