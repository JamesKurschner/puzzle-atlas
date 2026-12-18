import Foundation

/// Sliding tile puzzle. `tiles[i] == 0` is the gap; solved is 1, 2, ..., n²-1, 0.
public struct SlidePuzzle: Codable, Hashable, Sendable {
    public let size: Int
    public private(set) var tiles: [Int]

    public init(size: Int, tiles: [Int]) {
        self.size = size
        self.tiles = tiles
    }

    public static func solved(size: Int) -> SlidePuzzle {
        SlidePuzzle(size: size, tiles: Array(1..<(size * size)) + [0])
    }

    public var isSolved: Bool { tiles == SlidePuzzle.solved(size: size).tiles }
    public var gap: Int { tiles.firstIndex(of: 0)! }

    /// Slides the tile at `index` (and any tiles between it and the gap) toward the gap.
    /// Returns false if the tile isn't in the gap's row or column.
    @discardableResult
    public mutating func slide(_ index: Int) -> Bool {
        let g = gap
        let (gr, gc, r, c) = (g / size, g % size, index / size, index % size)
        guard index != g, gr == r || gc == c else { return false }
        let step = gr == r ? (c < gc ? -1 : 1) : (r < gr ? -size : size)
        var cur = g
        while cur != index {
            tiles.swapAt(cur, cur + step)
            cur += step
        }
        return true
    }
}

public enum SlideGenerator {
    public static func size(for d: Difficulty) -> Int {
        switch d { case .easy: 3; case .medium: 4; case .hard: 5 }
    }

    /// Shuffles with random legal moves, so every puzzle is solvable.
    public static func generate(seed: UInt64, difficulty: Difficulty) -> SlidePuzzle {
        var rng = SeededRandom(seed: seed)
        let n = size(for: difficulty)
        var p = SlidePuzzle.solved(size: n)
        var last = -1
        for _ in 0..<(n * n * 30) {
            let g = p.gap
            let options = [g - n, g + n, g % n > 0 ? g - 1 : -1, g % n < n - 1 ? g + 1 : -1]
                .filter { $0 >= 0 && $0 < n * n && $0 != last }
            let pick = options[rng.int(options.count)]
            p.slide(pick)
            last = g
        }
        if p.isSolved { p.slide(p.gap % n > 0 ? p.gap - 1 : p.gap + 1) }
        return p
    }
}
