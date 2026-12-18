import Foundation

/// A placed word in a crossword.
public struct CrosswordClue: Identifiable, Hashable, Codable, Sendable {
    public var id: String { "\(number)-\(axis.rawValue)" }
    public let number: Int
    public let axis: WordAxis
    public let start: GridPoint
    public let answer: String
    public let clue: String

    public var length: Int { answer.count }

    public var cells: [GridPoint] {
        let d = axis.delta
        return (0..<length).map { GridPoint(start.row + d.dr * $0, start.col + d.dc * $0) }
    }
}

/// A complete crossword puzzle. `solution[r][c] == nil` means a blocked square.
public struct Crossword: Codable, Hashable, Sendable {
    public let rows: Int
    public let cols: Int
    public let solution: [[Character?]]
    public let clues: [CrosswordClue]
    /// Number printed in the corner of a cell, if any.
    public let numbers: [GridPoint: Int]

    public var across: [CrosswordClue] { clues.filter { $0.axis == .across }.sorted { $0.number < $1.number } }
    public var down: [CrosswordClue] { clues.filter { $0.axis == .down }.sorted { $0.number < $1.number } }

    public func isOpen(_ p: GridPoint) -> Bool {
        p.row >= 0 && p.row < rows && p.col >= 0 && p.col < cols && solution[p.row][p.col] != nil
    }

    public func letter(at p: GridPoint) -> Character? {
        isOpen(p) ? solution[p.row][p.col] : nil
    }

    /// Clue running through `p` in the given direction.
    public func clue(at p: GridPoint, axis: WordAxis) -> CrosswordClue? {
        clues.first { $0.axis == axis && $0.cells.contains(p) }
    }

    public var openCellCount: Int { solution.joined().compactMap { $0 }.count }

    // Character isn't Codable; encode the grid as strings with "#" for blocks.
    enum CodingKeys: String, CodingKey { case rows, cols, grid, clues }

    public init(rows: Int, cols: Int, solution: [[Character?]], clues: [CrosswordClue]) {
        self.rows = rows
        self.cols = cols
        self.solution = solution
        self.clues = clues
        var nums: [GridPoint: Int] = [:]
        for c in clues { nums[c.start] = c.number }
        self.numbers = nums
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let rows = try c.decode(Int.self, forKey: .rows)
        let cols = try c.decode(Int.self, forKey: .cols)
        let grid = try c.decode([String].self, forKey: .grid)
        let clues = try c.decode([CrosswordClue].self, forKey: .clues)
        let solution = grid.map { $0.map { $0 == "#" ? nil : Character(String($0)) } }
        self.init(rows: rows, cols: cols, solution: solution, clues: clues)
    }

    public func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(rows, forKey: .rows)
        try c.encode(cols, forKey: .cols)
        try c.encode(solution.map { String($0.map { $0 ?? "#" }) }, forKey: .grid)
        try c.encode(clues, forKey: .clues)
    }

    public static func == (a: Crossword, b: Crossword) -> Bool {
        a.rows == b.rows && a.cols == b.cols && a.clues == b.clues
    }

    public func hash(into h: inout Hasher) { h.combine(clues) }
}
