import SwiftUI
import PuzzleKit

/// Everything the hub needs to know about one game.
/// To add a game: write a view that takes a `PuzzleRequest`, then add one entry to `GameCatalog.all`.
struct GameInfo: Identifiable {
    let id: String
    let title: String
    let tagline: String
    let symbol: String          // SF Symbol name (free, no art budget needed)
    let tint: Color
    let category: GameCategory
    let howToPlay: String
    let makeView: (PuzzleRequest) -> AnyView
}

enum GameCategory: String, CaseIterable, Identifiable {
    case words = "Word Games"
    case numbers = "Number Games"
    case logic = "Logic Games"
    var id: String { rawValue }
}

enum GameCatalog {
    static let all: [GameInfo] = [
        GameInfo(
            id: "crossword", title: "Crossword", tagline: "Fresh clues every day",
            symbol: "square.grid.3x3.square", tint: .indigo, category: .words,
            howToPlay: "Tap a square to pick a word, tap it again to switch between Across and Down. Type letters to fill the grid. Every answer fits its clue.",
            makeView: { AnyView(CrosswordGameView(request: $0)) }),
        GameInfo(
            id: "wordsearch", title: "Word Seek", tagline: "Find the hidden words",
            symbol: "magnifyingglass", tint: .teal, category: .words,
            howToPlay: "Drag across letters in a straight line to circle a word from the list. Harder levels hide words diagonally and backwards.",
            makeView: { AnyView(WordSearchGameView(request: $0)) }),
        GameInfo(
            id: "sudoku", title: "Sudoku", tagline: "Classic number place",
            symbol: "number.square", tint: .orange, category: .numbers,
            howToPlay: "Fill every row, column and 3×3 box with the digits 1 to 9, with no repeats.",
            makeView: { AnyView(SudokuGameView(request: $0)) }),
        GameInfo(
            id: "nonogram", title: "Pixel Logic", tagline: "Reveal the hidden picture",
            symbol: "square.grid.4x3.fill", tint: .pink, category: .logic,
            howToPlay: "Numbers show the runs of shaded squares in each row and column, in order. Shade squares to satisfy every number. Use the X mode to mark squares you know are empty.",
            makeView: { AnyView(NonogramGameView(request: $0)) }),
        GameInfo(
            id: "lights", title: "Lights Off", tagline: "Switch off every light",
            symbol: "lightbulb.fill", tint: .yellow, category: .logic,
            howToPlay: "Tapping a light flips it and its neighbours above, below, left and right. Turn every light off.",
            makeView: { AnyView(LightsOutGameView(request: $0)) }),
    ]

    static func game(_ id: String) -> GameInfo? { all.first { $0.id == id } }
}

/// What to generate: a daily puzzle or a numbered level.
struct PuzzleRequest: Hashable, Identifiable {
    enum Mode: Hashable {
        case daily(DayKey)
        case level(Int)
    }

    let gameID: String
    let difficulty: Difficulty
    let mode: Mode

    var id: String { "\(gameID)-\(difficulty.rawValue)-\(mode)" }

    var seed: UInt64 {
        switch mode {
        case .daily(let day):
            PuzzleSeed.daily(gameID: gameID, year: day.year, month: day.month, day: day.day)
        case .level(let n):
            PuzzleSeed.level(gameID: gameID, difficulty: difficulty, number: n)
        }
    }

    var title: String {
        switch mode {
        case .daily: "Daily Puzzle"
        case .level(let n): "\(difficulty.title) · Level \(n)"
        }
    }

    var isDaily: Bool { if case .daily = mode { true } else { false } }
}

/// Calendar day in the player's time zone, used for dailies and streaks.
struct DayKey: Hashable, Codable, Comparable {
    let year: Int, month: Int, day: Int

    static var today: DayKey { DayKey(Date()) }

    init(_ date: Date, calendar: Calendar = .current) {
        let c = calendar.dateComponents([.year, .month, .day], from: date)
        year = c.year ?? 2026; month = c.month ?? 1; day = c.day ?? 1
    }

    var date: Date {
        Calendar.current.date(from: DateComponents(year: year, month: month, day: day)) ?? Date()
    }

    func adding(days: Int) -> DayKey {
        DayKey(Calendar.current.date(byAdding: .day, value: days, to: date) ?? date)
    }

    static func < (a: DayKey, b: DayKey) -> Bool {
        (a.year, a.month, a.day) < (b.year, b.month, b.day)
    }
}
