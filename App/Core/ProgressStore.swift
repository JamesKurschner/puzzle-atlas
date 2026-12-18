import SwiftUI
import PuzzleKit

/// Saves levels, best times, daily completions, streaks and hint balance.
/// Everything stays on device (UserDefaults), so no server is needed.
@Observable
final class ProgressStore {
    struct GameProgress: Codable {
        var nextLevel: [String: Int] = [:]       // difficulty rawValue -> next level number
        var solved: Int = 0
        var bestSeconds: [String: Int] = [:]     // difficulty rawValue -> best time
        var dailyDone: [DayKey] = []
    }

    struct Saved: Codable {
        var games: [String: GameProgress] = [:]
        var hints: Int = 3
        var lastStreakDay: DayKey?
        var streak: Int = 0
        var totalSolved: Int = 0
        var preferredDifficulty: [String: Difficulty] = [:]
    }

    private(set) var saved: Saved
    private let key = "progress.v1"
    private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        if let data = defaults.data(forKey: key), let s = try? JSONDecoder().decode(Saved.self, from: data) {
            saved = s
        } else {
            saved = Saved()
        }
    }

    private func persist() {
        if let data = try? JSONEncoder().encode(saved) { defaults.set(data, forKey: key) }
    }

    // MARK: Levels

    func nextLevel(_ gameID: String, _ d: Difficulty) -> Int {
        saved.games[gameID]?.nextLevel[d.rawValue] ?? 1
    }

    func solvedCount(_ gameID: String) -> Int { saved.games[gameID]?.solved ?? 0 }

    func bestTime(_ gameID: String, _ d: Difficulty) -> Int? {
        saved.games[gameID]?.bestSeconds[d.rawValue]
    }

    func difficulty(for gameID: String) -> Difficulty {
        saved.preferredDifficulty[gameID] ?? .easy
    }

    func setDifficulty(_ d: Difficulty, for gameID: String) {
        saved.preferredDifficulty[gameID] = d
        persist()
    }

    func isDailyDone(_ gameID: String, day: DayKey = .today) -> Bool {
        saved.games[gameID]?.dailyDone.contains(day) ?? false
    }

    var streak: Int {
        guard let last = saved.lastStreakDay else { return 0 }
        return last >= DayKey.today.adding(days: -1) ? saved.streak : 0
    }

    var totalSolved: Int { saved.totalSolved }

    /// Records a win and returns true if it was a new best time.
    @discardableResult
    func recordWin(_ request: PuzzleRequest, seconds: Int) -> Bool {
        var g = saved.games[request.gameID] ?? GameProgress()
        g.solved += 1
        saved.totalSolved += 1
        let d = request.difficulty.rawValue
        var isBest = false
        if g.bestSeconds[d].map({ seconds < $0 }) ?? true {
            g.bestSeconds[d] = seconds
            isBest = true
        }
        switch request.mode {
        case .level(let n):
            g.nextLevel[d] = max(g.nextLevel[d] ?? 1, n + 1)
        case .daily(let day):
            if !g.dailyDone.contains(day) { g.dailyDone.append(day) }
            g.dailyDone = Array(g.dailyDone.suffix(60))
            updateStreak(day)
        }
        saved.games[request.gameID] = g
        persist()
        return isBest
    }

    private func updateStreak(_ day: DayKey) {
        guard day == .today else { return }
        if saved.lastStreakDay == day { return }
        saved.streak = saved.lastStreakDay == day.adding(days: -1) ? saved.streak + 1 : 1
        saved.lastStreakDay = day
    }

    // MARK: Hints

    var hints: Int { saved.hints }

    func addHints(_ n: Int) {
        saved.hints += n
        persist()
    }

    func spendHint() -> Bool {
        guard saved.hints > 0 else { return false }
        saved.hints -= 1
        persist()
        return true
    }
}
