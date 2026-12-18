import Foundation

public enum Difficulty: String, CaseIterable, Codable, Sendable, Identifiable {
    case easy, medium, hard
    public var id: String { rawValue }
    public var title: String { rawValue.capitalized }
}

public struct GridPoint: Hashable, Codable, Sendable {
    public var row: Int
    public var col: Int
    public init(_ row: Int, _ col: Int) { self.row = row; self.col = col }
}

public enum WordAxis: String, Codable, Sendable {
    case across, down
    public var delta: (dr: Int, dc: Int) { self == .across ? (0, 1) : (1, 0) }
    public var other: WordAxis { self == .across ? .down : .across }
}
