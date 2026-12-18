import SwiftUI
import PuzzleKit

struct LightsOutGameView: View {
    let request: PuzzleRequest

    var body: some View {
        PuzzleLoader(request: request, generate: { LightsOutGenerator.generate(seed: $0, difficulty: $1) }) {
            LightsOutBoard(start: $0)
        }
    }
}

private struct LightsOutBoard: View {
    @Environment(\.gameActions) private var actions
    @State private var board: LightsOut
    /// Presses still needed to solve (pressing a square twice cancels out).
    @State private var remaining: Set<GridPoint>
    @State private var moves = 0
    @State private var hinted: GridPoint?

    init(start: LightsOut) {
        _board = State(initialValue: start)
        _remaining = State(initialValue: Set(start.solutionPresses))
    }

    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Text("Moves: \(moves)").monospacedDigit().foregroundStyle(.secondary)
                Spacer()
                Button("Restart", systemImage: "arrow.counterclockwise") { restart() }
                    .buttonStyle(.pill)
                HintButton { hinted = remaining.sorted { ($0.row, $0.col) < ($1.row, $1.col) }.first }
            }
            .controlBar()
            SquareBoard(rows: board.size, cols: board.size, card: false) { size in
                VStack(spacing: 0) {
                    ForEach(0..<board.size, id: \.self) { r in
                        HStack(spacing: 0) {
                            ForEach(0..<board.size, id: \.self) { c in
                                let p = GridPoint(r, c)
                                let on = board.lights[r][c]
                                RoundedRectangle(cornerRadius: size * 0.2)
                                    .fill(on ? Color.yellow.gradient : Color.gray.opacity(0.25).gradient)
                                    .shadow(color: on ? .yellow.opacity(0.8) : .clear, radius: size * 0.15)
                                    .overlay {
                                        if hinted == p {
                                            RoundedRectangle(cornerRadius: size * 0.2).strokeBorder(.red, lineWidth: 3)
                                        }
                                    }
                                    .padding(size * 0.06)
                                    .frame(width: size, height: size)
                                    .contentShape(Rectangle())
                                    .onTapGesture { press(p) }
                            }
                        }
                    }
                }
                .animation(.easeOut(duration: 0.15), value: board.lights)
            }
            .padding()
            .background(Color.black.opacity(0.82), in: RoundedRectangle(cornerRadius: 28, style: .continuous))
            .shadow(color: .black.opacity(0.3), radius: 16, y: 8)
            Spacer(minLength: 0)
        }
        .padding(.top, 8)
        .sensoryFeedback(.impact(weight: .light), trigger: moves)
    }

    @State private var original: LightsOut?

    private func press(_ p: GridPoint) {
        if original == nil { original = board }
        board.press(p)
        moves += 1
        if remaining.contains(p) { remaining.remove(p) } else { remaining.insert(p) }
        if hinted == p { hinted = nil }
        if board.isSolved { actions.solved() }
    }

    private func restart() {
        guard let original else { return }
        board = original
        remaining = Set(original.solutionPresses)
        moves = 0
        hinted = nil
    }
}
