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
    case logic = "Logic"
    case words = "Words"
    case numbers = "Numbers"
    case quick = "Quick Play"
    var id: String { rawValue }
}

enum GameCatalog {
    /// All games are equals; the hub groups them by category and features a different one each day.
    static let all: [GameInfo] = [
        // Logic
        GameInfo(
            id: "nonogram", title: "Pixel Logic", tagline: "Reveal the hidden picture",
            symbol: "square.grid.4x3.fill", tint: .pink, category: .logic,
            howToPlay: "Numbers show the runs of shaded squares in each row and column, in order. Shade squares to satisfy every number. Use the X mode to mark squares you know are empty.",
            makeView: { AnyView(NonogramGameView(request: $0)) }),
        GameInfo(
            id: "mines", title: "Mine Field", tagline: "Clear the field, dodge the mines",
            symbol: "flag.fill", tint: .green, category: .logic,
            howToPlay: "Each number tells how many of the 8 squares around it hide a mine. Open every safe square. Long-press (or use flag mode) to flag a mine. Tap a number whose mines are all flagged to open its other neighbours.",
            makeView: { AnyView(MinesGameView(request: $0)) }),
        GameInfo(
            id: "binary", title: "Sun & Moon", tagline: "Balance every row and column",
            symbol: "circle.lefthalf.filled", tint: .orange, category: .logic,
            howToPlay: "Fill the grid with suns and moons. Every row and column has the same number of each, no three of the same sit side by side, and no two rows or columns are identical.",
            makeView: { AnyView(BinaryGameView(request: $0)) }),
        GameInfo(
            id: "lights", title: "Lights Off", tagline: "Switch off every light",
            symbol: "lightbulb.fill", tint: .yellow, category: .logic,
            howToPlay: "Tapping a light flips it and its neighbours above, below, left and right. Turn every light off.",
            makeView: { AnyView(LightsOutGameView(request: $0)) }),
        GameInfo(
            id: "stars", title: "Star Fields", tagline: "One star per row, column and field",
            symbol: "star.square.on.square", tint: Color(red: 0.85, green: 0.55, blue: 0.1), category: .logic,
            howToPlay: "Place one star in every row, every column and every colored field. Stars can't touch each other, not even at the corners. Tap once to mark a square as empty, twice for a star.",
            makeView: { AnyView(StarsGameView(request: $0)) }),
        GameInfo(
            id: "trail", title: "Number Trail", tagline: "Connect 1 to the end",
            symbol: "point.3.connected.trianglepath.dotted", tint: Color(red: 0.2, green: 0.6, blue: 0.45), category: .numbers,
            howToPlay: "Fill every square with the numbers 1 up to the last, so each number touches the next one, sideways or diagonally. Bold numbers are fixed.",
            makeView: { AnyView(TrailGameView(request: $0)) }),
        // Words
        GameInfo(
            id: "crossword", title: "Crossword", tagline: "Fill the grid from the clues",
            symbol: "square.grid.3x3.square", tint: .indigo, category: .words,
            howToPlay: "Tap a square to pick a word, tap it again to switch between Across and Down. Type letters to fill the grid. Every answer fits its clue.",
            makeView: { AnyView(CrosswordGameView(request: $0)) }),
        GameInfo(
            id: "wordsearch", title: "Word Seek", tagline: "Find the hidden words",
            symbol: "magnifyingglass", tint: .teal, category: .words,
            howToPlay: "Drag across letters in a straight line to circle a word from the list. Harder levels hide words diagonally and backwards.",
            makeView: { AnyView(WordSearchGameView(request: $0)) }),
        GameInfo(
            id: "scramble", title: "Scramble", tagline: "Unjumble five words",
            symbol: "textformat.abc", tint: .blue, category: .words,
            howToPlay: "Tap the letter tiles in order to spell the hidden word. Stuck? Show the clue for free, or use a hint to lock in the next letter.",
            makeView: { AnyView(ScrambleGameView(request: $0)) }),
        GameInfo(
            id: "cipher", title: "Code Breaker", tagline: "Crack the secret message",
            symbol: "key.fill", tint: .brown, category: .words,
            howToPlay: "Every letter in the message has been swapped for another. Tap a code letter and type what you think it stands for; every copy updates at once. A few letters start unlocked.",
            makeView: { AnyView(CipherGameView(request: $0)) }),
        // Numbers
        GameInfo(
            id: "target", title: "Target Number", tagline: "Make the number with + − × ÷",
            symbol: "target", tint: .red, category: .numbers,
            howToPlay: "Tap a number, an operation, then another number to combine them. The result becomes a new tile. Reach the target exactly. You don't have to use every number.",
            makeView: { AnyView(TargetGameView(request: $0)) }),
        GameInfo(
            id: "sudoku", title: "Sudoku", tagline: "Classic number place",
            symbol: "number.square", tint: .orange, category: .numbers,
            howToPlay: "Fill every row, column and 3×3 box with the digits 1 to 9, with no repeats.",
            makeView: { AnyView(SudokuGameView(request: $0)) }),
        GameInfo(
            id: "slide", title: "Slide Tiles", tagline: "Put the numbers back in order",
            symbol: "square.grid.3x3.topleft.filled", tint: .purple, category: .numbers,
            howToPlay: "Tap a tile in the same row or column as the gap to slide it. Arrange the tiles 1, 2, 3… left to right, top to bottom, with the gap last.",
            makeView: { AnyView(SlideGameView(request: $0)) }),
        // Quick play
        GameInfo(
            id: "colorsort", title: "Color Sort", tagline: "One color per tube",
            symbol: "testtube.2", tint: .purple, category: .quick,
            howToPlay: "Tap a tube, then another, to pour the top ball across. A ball can only land on the same color or in an empty tube. Finish with every tube holding a single color.",
            makeView: { AnyView(ColorSortGameView(request: $0)) }),
        GameInfo(
            id: "pairs", title: "Pairs", tagline: "Test your memory",
            symbol: "rectangle.on.rectangle", tint: .mint, category: .quick,
            howToPlay: "Flip two cards at a time. Matching pictures stay face up. Find every pair in as few turns as you can.",
            makeView: { AnyView(PairsGameView(request: $0)) }),
        GameInfo(
            id: "maze", title: "Maze Runner", tagline: "Find the way out",
            symbol: "point.topleft.down.to.point.bottomright.curvepath", tint: .cyan, category: .quick,
            howToPlay: "Swipe or use the arrows to roll the ball through the corridors to the flag. Each swipe rolls until the next junction.",
            makeView: { AnyView(MazeGameView(request: $0)) }),
    ]

    /// A different game is featured each day, so no single game is "the" game.
    static func featured(on day: DayKey = .today) -> GameInfo {
        let index = Int(PuzzleSeed.hash("featured:\(day.year)-\(day.month)-\(day.day)") % UInt64(all.count))
        return all[index]
    }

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
