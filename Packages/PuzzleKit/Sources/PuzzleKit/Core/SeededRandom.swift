import Foundation

/// Deterministic, platform-independent RNG (SplitMix64).
/// The same seed always produces the same puzzle on every device, which is
/// what makes "Daily" puzzles and numbered levels shareable.
public struct SeededRandom: RandomNumberGenerator {
    private var state: UInt64

    public init(seed: UInt64) {
        state = seed &+ 0x9E37_79B9_7F4A_7C15
    }

    public mutating func next() -> UInt64 {
        state &+= 0x9E37_79B9_7F4A_7C15
        var z = state
        z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
        z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
        return z ^ (z >> 31)
    }

    /// Uniform integer in 0..<upperBound without modulo bias.
    public mutating func int(_ upperBound: Int) -> Int {
        precondition(upperBound > 0)
        let bound = UInt64(upperBound)
        let threshold = (0 &- bound) % bound
        while true {
            let r = next()
            if r >= threshold { return Int(r % bound) }
        }
    }

    public mutating func int(in range: ClosedRange<Int>) -> Int {
        range.lowerBound + int(range.count)
    }

    public mutating func double() -> Double {
        Double(next() >> 11) / Double(1 << 53)
    }

    public mutating func chance(_ p: Double) -> Bool { double() < p }

    public mutating func shuffle<T>(_ array: inout [T]) {
        guard array.count > 1 else { return }
        for i in stride(from: array.count - 1, to: 0, by: -1) {
            array.swapAt(i, int(i + 1))
        }
    }

    public mutating func shuffled<T>(_ array: [T]) -> [T] {
        var copy = array
        shuffle(&copy)
        return copy
    }

    public mutating func pick<T>(_ array: [T]) -> T? {
        array.isEmpty ? nil : array[int(array.count)]
    }
}

/// Builds stable seeds for daily puzzles and level numbers.
public enum PuzzleSeed {
    /// FNV-1a hash so seeds don't depend on Swift's randomized `hashValue`.
    public static func hash(_ string: String) -> UInt64 {
        var h: UInt64 = 0xCBF2_9CE4_8422_2325
        for byte in string.utf8 {
            h ^= UInt64(byte)
            h = h &* 0x0000_0100_0000_01B3
        }
        return h
    }

    public static func daily(gameID: String, year: Int, month: Int, day: Int) -> UInt64 {
        hash("daily:\(gameID):\(year)-\(month)-\(day)")
    }

    public static func level(gameID: String, difficulty: Difficulty, number: Int) -> UInt64 {
        hash("level:\(gameID):\(difficulty.rawValue):\(number)")
    }
}
