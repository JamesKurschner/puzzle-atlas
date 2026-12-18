import Foundation

/// Tap a light to toggle it and its four neighbours; turn every light off.
public struct LightsOut: Codable, Hashable, Sendable {
    public let size: Int
    public var lights: [[Bool]]
    /// Presses that produced this board (pressing them again solves it).
    public let solutionPresses: [GridPoint]

    public var isSolved: Bool { !lights.joined().contains(true) }

    public mutating func press(_ p: GridPoint) {
        for (dr, dc) in [(0, 0), (1, 0), (-1, 0), (0, 1), (0, -1)] {
            let r = p.row + dr, c = p.col + dc
            if r >= 0, r < size, c >= 0, c < size { lights[r][c].toggle() }
        }
    }
}

public enum LightsOutGenerator {
    public static func generate(seed: UInt64, difficulty: Difficulty) -> LightsOut {
        var rng = SeededRandom(seed: seed)
        let (size, presses): (Int, Int) = switch difficulty {
        case .easy: (4, 4)
        case .medium: (5, 7)
        case .hard: (6, 11)
        }
        var cells: [GridPoint] = []
        for r in 0..<size { for c in 0..<size { cells.append(GridPoint(r, c)) } }
        while true {
            let chosen = Array(rng.shuffled(cells).prefix(presses))
            var board = LightsOut(size: size, lights: Array(repeating: Array(repeating: false, count: size), count: size), solutionPresses: chosen)
            for p in chosen { board.press(p) }
            if !board.isSolved { return board }
        }
    }
}
