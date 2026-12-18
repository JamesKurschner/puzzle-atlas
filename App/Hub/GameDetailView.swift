import SwiftUI
import PuzzleKit

struct GameDetailView: View {
    let game: GameInfo
    let onPlay: (PuzzleRequest) -> Void
    @Environment(ProgressStore.self) private var progress

    var body: some View {
        let difficulty = progress.difficulty(for: game.id)
        let level = progress.nextLevel(game.id, difficulty)
        List {
            Section {
                VStack(spacing: 12) {
                    Image(systemName: game.symbol)
                        .font(.system(size: 44))
                        .foregroundStyle(.white)
                        .frame(width: 88, height: 88)
                        .background(game.tint.gradient, in: RoundedRectangle(cornerRadius: 24))
                    Text(game.tagline).foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .listRowBackground(Color.clear)
            }
            Section("Difficulty") {
                Picker("Difficulty", selection: Binding(
                    get: { difficulty },
                    set: { progress.setDifficulty($0, for: game.id) })) {
                    ForEach(Difficulty.allCases) { Text($0.title).tag($0) }
                }
                .pickerStyle(.segmented)
                if let best = progress.bestTime(game.id, difficulty) {
                    LabeledContent("Best time", value: best.clockString)
                }
            }
            Section {
                Button {
                    onPlay(PuzzleRequest(gameID: game.id, difficulty: difficulty, mode: .level(level)))
                } label: {
                    Label("Play level \(level)", systemImage: "play.fill").font(.headline)
                }
                Button {
                    onPlay(PuzzleRequest(gameID: game.id, difficulty: .medium, mode: .daily(.today)))
                } label: {
                    Label(progress.isDailyDone(game.id) ? "Replay today's puzzle" : "Today's puzzle",
                          systemImage: "calendar")
                }
            }
            Section("How to play") {
                Text(game.howToPlay).font(.callout)
            }
        }
        .scrollContentBackground(.hidden)
        .background { DestinationBackdrop(destination: progress.position.current.index) }
        .navigationTitle(game.title)
        .tint(game.tint)
    }
}
