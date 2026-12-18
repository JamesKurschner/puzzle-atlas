import Foundation

/// Cryptogram: a short phrase where every letter is swapped for another. Crack the code.
public struct Cryptogram: Codable, Hashable, Sendable {
    public let phrase: String            // plain text, uppercase
    public let cipher: [String: String]  // plain letter -> code letter
    public let category: String
    /// Letters given away at the start.
    public let revealed: Set<String>

    public var encoded: String {
        String(phrase.map { ch in cipher[String(ch)].map(Character.init) ?? ch })
    }

    public var decoder: [String: String] {
        Dictionary(uniqueKeysWithValues: cipher.map { ($0.value, $0.key) })
    }
}

public enum CryptogramGenerator {
    public static func generate(seed: UInt64, difficulty: Difficulty) -> Cryptogram {
        var rng = SeededRandom(seed: seed)
        // Phrases are the app's own clues ("Vast body of salt water"), so content stays original.
        let wordsWanted: ClosedRange<Int> = switch difficulty {
        case .easy: 3...4
        case .medium: 4...5
        case .hard: 5...8
        }
        let candidates = WordBank.all.filter {
            let words = $0.clue.split(separator: " ").count
            return wordsWanted.contains(words) && $0.clue.allSatisfy { $0.isLetter || $0 == " " || $0 == "," || $0 == "-" }
        }
        let entry = rng.pick(candidates) ?? WordBank.all[0]
        let phrase = entry.clue.uppercased()

        let alphabet = (65...90).map { String(UnicodeScalar($0)!) }
        // Derangement: no letter maps to itself.
        var shuffled = alphabet
        repeat { rng.shuffle(&shuffled) } while zip(alphabet, shuffled).contains { $0 == $1 }
        let cipher = Dictionary(uniqueKeysWithValues: zip(alphabet, shuffled))

        let used = Array(Set(phrase.compactMap { $0.isLetter ? String($0) : nil })).sorted()
        let giveaway: Int = switch difficulty { case .easy: 3; case .medium: 2; case .hard: 1 }
        let revealed = Set(rng.shuffled(used).prefix(min(giveaway, max(0, used.count - 2))))
        return Cryptogram(phrase: phrase, cipher: cipher, category: entry.category, revealed: revealed)
    }
}
