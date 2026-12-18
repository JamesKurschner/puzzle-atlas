import SwiftUI
import PuzzleKit

/// Hosts any game: timer, hints, completion card, next level, and ad breaks.
struct GamePlayView: View {
    let game: GameInfo
    @State var request: PuzzleRequest

    @Environment(\.dismiss) private var dismiss
    @Environment(ProgressStore.self) private var progress
    @Environment(AdsManager.self) private var ads

    @State private var startDate = Date()
    @State private var finishSeconds: Int?
    @State private var win: ProgressStore.WinResult?
    @State private var pendingHint: (() -> Void)?
    @State private var showHintOffer = false
    @State private var showHelp = false

    var body: some View {
        let place = Place(destination: progress.position.current)
        NavigationStack {
            game.makeView(request)
                .id(request.id)
                .padding(.horizontal, 12)
                .padding(.bottom, 6)
                .background { DestinationBackdrop(destination: place.destination.index) }
                .environment(\.place, place)
                .tint(place.theme.accent)
                .toolbarBackground(.hidden, for: .navigationBar)
                .environment(\.gameActions, GameActions(solved: handleSolved, useHint: handleHint))
                .disabled(finishSeconds != nil)
                .navigationTitle("")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Button { dismiss() } label: {
                            Image(systemName: "xmark").font(.headline)
                                .frame(width: 34, height: 34)
                                .background(.regularMaterial, in: Circle())
                        }
                        .accessibilityLabel("Close")
                    }
                    ToolbarItem(placement: .principal) {
                        VStack(spacing: 0) {
                            Text("\(game.title)").font(.headline)
                            Text("\(place.destination.flag) \(request.title)").font(.caption2).foregroundStyle(.secondary)
                        }
                        .padding(.horizontal, 14).padding(.vertical, 4)
                        .background(.regularMaterial, in: Capsule())
                    }
                    ToolbarItem(placement: .topBarTrailing) {
                        HStack(spacing: 8) {
                            TimelineView(.periodic(from: startDate, by: 1)) { ctx in
                                Label((finishSeconds ?? Int(ctx.date.timeIntervalSince(startDate))).clockString, systemImage: "timer")
                                    .font(.footnote.weight(.semibold).monospacedDigit())
                                    .padding(.horizontal, 10).padding(.vertical, 6)
                                    .background(.regularMaterial, in: Capsule())
                            }
                            Button { showHelp = true } label: {
                                Image(systemName: "questionmark").font(.headline)
                                    .frame(width: 34, height: 34)
                                    .background(.regularMaterial, in: Circle())
                            }
                            .accessibilityLabel("How to play")
                        }
                    }
                }
                .overlay {
                    if let seconds = finishSeconds, let win {
                        CompletionCard(
                            game: game, request: request, seconds: seconds, win: win,
                            onNext: goNext, onDone: finishAndClose)
                        .transition(.scale.combined(with: .opacity))
                    }
                }
                .animation(.spring(duration: 0.4), value: finishSeconds)
                .alert("Out of hints", isPresented: $showHintOffer) {
                    Button("Watch ad for \(AdConfig.hintsPerRewardedAd) hints") {
                        Task { await watchAdForHints() }
                    }
                    Button("Not now", role: .cancel) { pendingHint = nil }
                } message: {
                    Text("Watch a short video to get \(AdConfig.hintsPerRewardedAd) more hints.")
                }
                .sheet(isPresented: $showHelp) {
                    NavigationStack {
                        ScrollView {
                            Text(game.howToPlay).padding()
                        }
                        .navigationTitle("How to play \(game.title)")
                        .toolbar { Button("Done") { showHelp = false } }
                    }
                    .presentationDetents([.medium])
                }
        }
    }

    private func handleSolved() {
        guard finishSeconds == nil else { return }
        let seconds = max(1, Int(Date().timeIntervalSince(startDate)))
        win = progress.recordWin(request, seconds: seconds)
        finishSeconds = seconds
    }

    private func handleHint(_ action: @escaping () -> Void) {
        if progress.spendHint() {
            action()
        } else {
            pendingHint = action
            showHintOffer = true
        }
    }

    private func watchAdForHints() async {
        if await ads.showRewarded() {
            progress.addHints(AdConfig.hintsPerRewardedAd)
            if let hint = pendingHint, progress.spendHint() { hint() }
        }
        pendingHint = nil
    }

    private func goNext() {
        Task {
            await ads.puzzleFinished()
            let next: Int
            switch request.mode {
            case .level(let n): next = n + 1
            case .daily: next = progress.nextLevel(game.id, request.difficulty)
            }
            request = PuzzleRequest(gameID: game.id, difficulty: request.difficulty, mode: .level(next))
            finishSeconds = nil
            win = nil
            startDate = Date()
        }
    }

    private func finishAndClose() {
        Task {
            await ads.puzzleFinished()
            dismiss()
        }
    }
}

private struct CompletionCard: View {
    let game: GameInfo
    let request: PuzzleRequest
    let seconds: Int
    let win: ProgressStore.WinResult
    let onNext: () -> Void
    let onDone: () -> Void

    @State private var stamped = false

    var body: some View {
        VStack(spacing: 14) {
            StampView(game: game, size: 96, seed: seconds)
                .scaleEffect(stamped ? 1 : 2.2)
                .opacity(stamped ? 1 : 0)
                .rotationEffect(.degrees(stamped ? -8 : -30))
            Text("Solved!").font(.largeTitle.bold())
            Text("Time \(seconds.clockString)" + (win.newBest ? "  ·  New best!" : ""))
                .foregroundStyle(.secondary)

            if let arrived = win.arrived {
                VStack(spacing: 4) {
                    Text(arrived.flag).font(.system(size: 44))
                    Text("Welcome to \(arrived.city)!").font(.headline)
                    Text(arrived.fact).font(.footnote).multilineTextAlignment(.center).foregroundStyle(.secondary)
                }
                .padding(12)
                .frame(maxWidth: .infinity)
                .background(Theme.paper, in: RoundedRectangle(cornerRadius: 16))
            } else {
                JourneyProgress(position: win.position, compact: true)
                Text(win.stamps == 0 ? "Already stamped today"
                     : "+\(win.stamps) stamp\(win.stamps == 1 ? "" : "s") in \(win.stampedAt.city) \(win.stampedAt.flag)")
                    .font(.subheadline.weight(.semibold))
            }

            Button(action: onNext) {
                Text(request.isDaily ? "Play more levels" : "Next level")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(game.tint)
            Button("Done", action: onDone)
        }
        .padding(24)
        .frame(maxWidth: 340)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 28))
        .shadow(radius: 20)
        .padding()
        .sensoryFeedback(.success, trigger: stamped)
        .onAppear {
            withAnimation(.spring(duration: 0.35, bounce: 0.4).delay(0.15)) { stamped = true }
        }
    }
}
