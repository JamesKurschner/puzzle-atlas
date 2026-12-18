import Foundation

public struct WordEntry: Hashable, Codable, Sendable {
    public let word: String
    public let clue: String
    public let category: String

    public init(word: String, clue: String, category: String) {
        self.word = word.uppercased()
        self.clue = clue
        self.category = category
    }
}

public enum WordBank {
    /// All bundled entries, de-duplicated by word (first clue wins).
    public static let all: [WordEntry] = {
        var seen = Set<String>()
        var out: [WordEntry] = []
        for line in (wordBankRaw + "\n" + wordBankRawExtra).split(separator: "\n") {
            let parts = line.split(separator: "|", omittingEmptySubsequences: false).map {
                $0.trimmingCharacters(in: .whitespaces)
            }
            guard parts.count == 3 else { continue }
            let word = parts[0].uppercased()
            guard word.count >= 3, word.allSatisfy({ $0 >= "A" && $0 <= "Z" }) else { continue }
            guard seen.insert(word).inserted else { continue }
            out.append(WordEntry(word: word, clue: parts[1], category: parts[2]))
        }
        return out
    }()

    /// Themes usable for word search (the "Extra" and "General" filler categories are excluded).
    public static var themes: [String] {
        var seen = Set<String>()
        return all.map(\.category).filter { $0 != "Extra" && seen.insert($0).inserted }
    }

    static let fillerCategories: Set<String> = ["Extra", "General"]

    public static func entries(in category: String) -> [WordEntry] {
        all.filter { $0.category == category }
    }
}
