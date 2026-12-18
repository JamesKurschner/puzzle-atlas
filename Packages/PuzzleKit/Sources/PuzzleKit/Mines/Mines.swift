import Foundation

/// Classic mine-finding grid. Numbers count adjacent mines.
public struct MinesBoard: Codable, Hashable, Sendable {
    public let rows: Int
    public let cols: Int
    public let mines: Set<GridPoint>
    /// Cells revealed at the start (a safe opening, so the first move is never a guess).
    public let opening: Set<GridPoint>

    public func isMine(_ p: GridPoint) -> Bool { mines.contains(p) }

    public func neighbors(_ p: GridPoint) -> [GridPoint] {
        var out: [GridPoint] = []
        for dr in -1...1 {
            for dc in -1...1 where !(dr == 0 && dc == 0) {
                let q = GridPoint(p.row + dr, p.col + dc)
                if q.row >= 0, q.row < rows, q.col >= 0, q.col < cols { out.append(q) }
            }
        }
        return out
    }

    public func count(_ p: GridPoint) -> Int { neighbors(p).filter(isMine).count }

    /// Cells uncovered by revealing `p` (flood-fills through zeros).
    public func flood(from p: GridPoint) -> Set<GridPoint> {
        guard !isMine(p) else { return [p] }
        var seen: Set<GridPoint> = []
        var stack = [p]
        while let q = stack.popLast() {
            guard seen.insert(q).inserted else { continue }
            if count(q) == 0 {
                stack += neighbors(q).filter { !seen.contains($0) && !isMine($0) }
            }
        }
        return seen
    }

    public var safeCellCount: Int { rows * cols - mines.count }
}

public enum MinesGenerator {
    public static func generate(seed: UInt64, difficulty: Difficulty) -> MinesBoard {
        var rng = SeededRandom(seed: seed)
        let (rows, cols, count): (Int, Int, Int) = switch difficulty {
        case .easy: (9, 8, 10)
        case .medium: (12, 10, 20)
        case .hard: (14, 11, 32)
        }
        var cells: [GridPoint] = []
        for r in 0..<rows { for c in 0..<cols { cells.append(GridPoint(r, c)) } }
        // Keep a 3×3 safe zone around a random start so the opening is a real gap.
        let start = GridPoint(rng.int(in: 1...(rows - 2)), rng.int(in: 1...(cols - 2)))
        let safe = Set(cells.filter { abs($0.row - start.row) <= 1 && abs($0.col - start.col) <= 1 })
        let mines = Set(rng.shuffled(cells.filter { !safe.contains($0) }).prefix(count))
        var board = MinesBoard(rows: rows, cols: cols, mines: mines, opening: [])
        board = MinesBoard(rows: rows, cols: cols, mines: mines, opening: board.flood(from: start))
        return board
    }
}
