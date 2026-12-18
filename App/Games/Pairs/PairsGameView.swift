import SwiftUI
import PuzzleKit

struct PairsGameView: View {
    let request: PuzzleRequest
    var body: some View {
        PuzzleLoader(request: request, generate: { PairsGenerator.generate(seed: $0, difficulty: $1) }) {
            PairsPlay(deck: $0)
        }
    }
}

private struct PairsPlay: View {
    let deck: PairsDeck
    @Environment(\.gameActions) private var actions
    @State private var matched: Set<Int> = []
    @State private var faceUp: [Int] = []
    @State private var peek = false
    @State private var turns = 0

    /// Free SF Symbols used as card faces (must have at least PairsGenerator.symbolCount).
    static let symbols: [(String, Color)] = [
        ("star.fill", .yellow), ("heart.fill", .red), ("leaf.fill", .green), ("moon.fill", .indigo),
        ("sun.max.fill", .orange), ("cloud.fill", .cyan), ("bolt.fill", .yellow), ("flame.fill", .red),
        ("drop.fill", .blue), ("snowflake", .teal), ("tortoise.fill", .green), ("hare.fill", .brown),
        ("fish.fill", .blue), ("bird.fill", .orange), ("ant.fill", .brown), ("ladybug.fill", .red),
        ("pawprint.fill", .purple), ("tree.fill", .green), ("crown.fill", .yellow), ("gift.fill", .pink),
        ("music.note", .purple), ("bell.fill", .orange), ("key.fill", .gray), ("puzzlepiece.fill", .mint),
    ]

    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Text("Turns: \(turns)").monospacedDigit().foregroundStyle(.secondary)
                Spacer()
                HintButton { showPeek() }
            }
            SquareBoard(rows: deck.rows, cols: deck.cols) { size in
                VStack(spacing: 0) {
                    ForEach(0..<deck.rows, id: \.self) { r in
                        HStack(spacing: 0) {
                            ForEach(0..<deck.cols, id: \.self) { c in
                                card(r * deck.cols + c, size: size)
                            }
                        }
                    }
                }
            }
            Spacer(minLength: 0)
        }
        .padding(.top, 8)
        .sensoryFeedback(.success, trigger: matched.count)
    }

    private func card(_ i: Int, size: CGFloat) -> some View {
        let shown = peek || matched.contains(i) || faceUp.contains(i)
        let (name, color) = Self.symbols[deck.cards[i]]
        return ZStack {
            RoundedRectangle(cornerRadius: size * 0.16)
                .fill(shown ? Color(.secondarySystemBackground) : Color.mint)
            if shown {
                Image(systemName: name).font(.system(size: size * 0.45)).foregroundStyle(color)
            } else {
                Image(systemName: "questionmark").font(.system(size: size * 0.3, weight: .bold)).foregroundStyle(.white.opacity(0.8))
            }
        }
        .opacity(matched.contains(i) ? 0.45 : 1)
        .rotation3DEffect(.degrees(shown ? 0 : 180), axis: (x: 0, y: 1, z: 0))
        .animation(.easeInOut(duration: 0.25), value: shown)
        .padding(size * 0.05)
        .frame(width: size, height: size)
        .onTapGesture { flip(i) }
    }

    private func flip(_ i: Int) {
        guard !peek, !matched.contains(i), !faceUp.contains(i), faceUp.count < 2 else { return }
        faceUp.append(i)
        guard faceUp.count == 2 else { return }
        turns += 1
        let (a, b) = (faceUp[0], faceUp[1])
        if deck.cards[a] == deck.cards[b] {
            matched.formUnion([a, b])
            faceUp = []
            if matched.count == deck.cards.count { actions.solved() }
        } else {
            Task {
                try? await Task.sleep(for: .milliseconds(800))
                faceUp = []
            }
        }
    }

    /// Hint: show every card for a moment.
    private func showPeek() {
        peek = true
        Task {
            try? await Task.sleep(for: .seconds(1.2))
            peek = false
        }
    }
}
