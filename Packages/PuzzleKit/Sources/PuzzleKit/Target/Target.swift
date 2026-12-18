import Foundation

/// Reach the target by combining numbers with + − × ÷ (each number used at most once).
public struct TargetPuzzle: Codable, Hashable, Sendable {
    public let numbers: [Int]
    public let target: Int
    /// One known way to make the target, e.g. "(6 × 4) + 3".
    public let solution: String
}

public enum TargetGenerator {
    public static func generate(seed: UInt64, difficulty: Difficulty) -> TargetPuzzle {
        var rng = SeededRandom(seed: seed)
        let count: Int = switch difficulty { case .easy: 4; case .medium: 5; case .hard: 6 }
        let small = Array(1...10)
        let large = [15, 20, 25, 50, 75, 100]
        while true {
            var numbers = (0..<count).map { _ in small[rng.int(small.count)] }
            if difficulty != .easy { numbers[0] = large[rng.int(large.count)] }
            rng.shuffle(&numbers)
            // Build a random expression from a random subset so the target is reachable.
            var pool: [(Int, String)] = rng.shuffled(numbers).prefix(count - (difficulty == .easy ? 0 : 1)).map { ($0, "\($0)") }
            while pool.count > 1 {
                let (a, ea) = pool.removeLast()
                let (b, eb) = pool.removeLast()
                let ops = ["+", "−", "×", "÷"].filter { op in
                    switch op {
                    case "−": return a > b
                    case "÷": return b > 1 && a % b == 0
                    case "×": return a > 1 && b > 1 && a * b <= 999
                    default: return true
                    }
                }
                let op = ops[rng.int(ops.count)]
                let value: Int = switch op { case "+": a + b; case "−": a - b; case "×": a * b; default: a / b }
                pool.insert((value, "(\(ea) \(op) \(eb))"), at: 0)
            }
            let (target, expr) = pool[0]
            let range = difficulty == .easy ? 10...99 : 100...999
            if range.contains(target) && !numbers.contains(target) {
                var solution = expr
                if solution.hasPrefix("("), solution.hasSuffix(")") { solution = String(solution.dropFirst().dropLast()) }
                return TargetPuzzle(numbers: numbers, target: target, solution: solution)
            }
        }
    }
}
