import SwiftUI
import PuzzleKit

struct HubView: View {
    @Environment(ProgressStore.self) private var progress
    @State private var playing: ActiveGame?
    @State private var showSettings = false
    @State private var path: [String] = []

    struct ActiveGame: Identifiable {
        let game: GameInfo
        let request: PuzzleRequest
        var id: String { request.id }
    }

    var body: some View {
        NavigationStack(path: $path) {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    let night = DestinationTheme.forDestination(progress.position.current.index).night
                    HStack {
                        Text("Puzzle Atlas")
                            .font(.largeTitle.bold())
                            .foregroundStyle(night ? .white : .primary)
                            .shadow(color: .black.opacity(night ? 0.4 : 0), radius: 4)
                        Spacer()
                        Button { showSettings = true } label: {
                            Image(systemName: "gearshape.fill").font(.title3)
                                .frame(width: 40, height: 40)
                                .background(.regularMaterial, in: Circle())
                        }
                        .accessibilityLabel("Settings")
                        .tint(.primary)
                    }
                    NavigationLink(value: "passport") { JourneyCard() }
                        .buttonStyle(.plain)
                    StatsHeader()
                    FeaturedCard(game: GameCatalog.featured()) { game in
                        playing = ActiveGame(game: game, request: PuzzleRequest(
                            gameID: game.id, difficulty: .medium, mode: .daily(.today)))
                    }
                    DailyRow { game in
                        playing = ActiveGame(game: game, request: PuzzleRequest(
                            gameID: game.id, difficulty: .medium, mode: .daily(.today)))
                    }
                    ForEach(GameCategory.allCases) { category in
                        let games = GameCatalog.all.filter { $0.category == category }
                        if !games.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                Text(category.rawValue).font(.title3.bold()).sectionChip()
                                LazyVGrid(columns: [GridItem(.adaptive(minimum: 150), spacing: 12)], spacing: 12) {
                                    ForEach(games) { game in
                                        NavigationLink(value: game.id) { GameCard(game: game) }
                                            .buttonStyle(.plain)
                                    }
                                }
                            }
                        }
                    }
                }
                .padding()
            }
            .background { DestinationBackdrop(destination: progress.position.current.index) }
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(for: String.self) { id in
                if id == "passport" {
                    PassportView()
                } else if let game = GameCatalog.game(id) {
                    GameDetailView(game: game) { request in
                        playing = ActiveGame(game: game, request: request)
                    }
                }
            }
            .fullScreenCover(item: $playing) { active in
                GamePlayView(game: active.game, request: active.request)
            }
            .sheet(isPresented: $showSettings) { SettingsView() }
            .task {
                // Used by CI to screenshot each game: launch with `-screenshotGame <id>`.
                if UserDefaults.standard.bool(forKey: "screenshotPassport") { path = ["passport"] }
                if let id = UserDefaults.standard.string(forKey: "screenshotGame"), let game = GameCatalog.game(id) {
                    playing = ActiveGame(game: game, request: PuzzleRequest(gameID: id, difficulty: .medium, mode: .level(1)))
                }
            }
        }
    }
}

private struct StatsHeader: View {
    @Environment(ProgressStore.self) private var progress

    var body: some View {
        HStack(spacing: 12) {
            stat("\(progress.streak)", "Day streak", "flame.fill", .orange)
            stat("\(progress.stampTotal)", "Stamps", "seal.fill", Theme.ink)
            stat("\(progress.hints)", "Hints", "lightbulb.fill", .yellow)
        }
    }

    private func stat(_ value: String, _ label: String, _ symbol: String, _ color: Color) -> some View {
        VStack(spacing: 4) {
            Image(systemName: symbol).foregroundStyle(color)
            Text(value).font(.title2.bold()).monospacedDigit()
            Text(label).font(.caption).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(Theme.card, in: RoundedRectangle(cornerRadius: 16))
    }
}

private struct JourneyCard: View {
    @Environment(ProgressStore.self) private var progress

    var body: some View {
        let position = progress.position
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                Text(position.current.flag).font(.system(size: 44))
                VStack(alignment: .leading, spacing: 2) {
                    Text("YOU ARE IN").font(.caption.bold()).foregroundStyle(.secondary)
                    Text(position.current.city).font(.title2.bold())
                    Text(position.current.country).font(.subheadline).foregroundStyle(.secondary)
                }
                Spacer()
                VStack(spacing: 2) {
                    Image(systemName: "book.closed.fill").font(.title2)
                    Text("Passport").font(.caption2.bold())
                }
                .foregroundStyle(Theme.ink)
            }
            JourneyProgress(position: position, compact: true)
        }
        .padding()
        .background(Theme.card, in: RoundedRectangle(cornerRadius: 24))
        .overlay(RoundedRectangle(cornerRadius: 24).strokeBorder(Theme.ink.opacity(0.25), style: StrokeStyle(lineWidth: 1.5, dash: [6, 4])))
    }
}

private struct FeaturedCard: View {
    @Environment(ProgressStore.self) private var progress
    let game: GameInfo
    let onPlay: (GameInfo) -> Void

    var body: some View {
        Button { onPlay(game) } label: {
            HStack(spacing: 16) {
                Image(systemName: game.symbol)
                    .font(.system(size: 34))
                    .foregroundStyle(.white)
                    .frame(width: 72, height: 72)
                    .background(.white.opacity(0.2), in: RoundedRectangle(cornerRadius: 18))
                VStack(alignment: .leading, spacing: 4) {
                    Text("GAME OF THE DAY").font(.caption.bold()).opacity(0.8)
                    Text(game.title).font(.title2.bold())
                    Text(progress.isDailyDone(game.id) ? "Solved today ✓" : game.tagline).font(.subheadline).opacity(0.9)
                }
                Spacer()
                Image(systemName: "play.circle.fill").font(.largeTitle)
            }
            .foregroundStyle(.white)
            .padding()
            .background(game.tint.gradient, in: RoundedRectangle(cornerRadius: 24))
        }
        .buttonStyle(.plain)
    }
}

private struct DailyRow: View {
    @Environment(ProgressStore.self) private var progress
    let onPlay: (GameInfo) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Today's puzzles").font(.title3.bold()).sectionChip()
                Spacer()
                Text(Date.now, format: .dateTime.month().day()).font(.subheadline.weight(.semibold)).sectionChip()
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(GameCatalog.all) { game in
                        let done = progress.isDailyDone(game.id)
                        Button { onPlay(game) } label: {
                            VStack(spacing: 8) {
                                Image(systemName: done ? "checkmark.circle.fill" : game.symbol)
                                    .font(.title)
                                    .foregroundStyle(done ? .green : game.tint)
                                Text(game.title).font(.footnote.weight(.semibold))
                            }
                            .frame(width: 96, height: 96)
                            .background(Theme.card, in: RoundedRectangle(cornerRadius: 18))
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }
}

private struct GameCard: View {
    @Environment(ProgressStore.self) private var progress
    let game: GameInfo

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: game.symbol)
                .font(.title)
                .foregroundStyle(.white)
                .frame(width: 52, height: 52)
                .background(game.tint.gradient, in: RoundedRectangle(cornerRadius: 14))
            Text(game.title).font(.headline)
            Text(game.tagline).font(.caption).foregroundStyle(.secondary).lineLimit(2)
            Text("\(progress.solvedCount(game.id)) solved").font(.caption2).foregroundStyle(.tertiary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Theme.card, in: RoundedRectangle(cornerRadius: 20))
    }
}
