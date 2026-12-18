import SwiftUI
import PuzzleKit

struct BinaryGameView: View {
    let request: PuzzleRequest
    var body: some View {
        PuzzleLoader(request: request, generate: { BinaryGenerator.generate(seed: $0, difficulty: $1) }) {
            BinaryPlay(puzzle: $0)
        }
    }
}

private struct BinaryPlay: View {
    let puzzle: BinaryPuzzle
    @Environment(\.gameActions) private var actions
    @State private var values: [Int]
    @State private var showErrors = false

    init(puzzle: BinaryPuzzle) {
        self.puzzle = puzzle
        _values = State(initialValue: puzzle.givens)
    }

    private var n: Int { puzzle.size }

    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Toggle("Show mistakes", isOn: $showErrors).toggleStyle(.button).buttonStyle(.bordered)
                Spacer()
                HintButton { hint() }
            }
            Text("Tap to cycle: sun, moon, empty").font(.caption).foregroundStyle(.secondary)
            SquareBoard(rows: n, cols: n) { size in
                VStack(spacing: 0) {
                    ForEach(0..<n, id: \.self) { r in
                        HStack(spacing: 0) {
                            ForEach(0..<n, id: \.self) { c in cell(r * n + c, size: size) }
                        }
                    }
                }
            }
            Spacer(minLength: 0)
        }
        .padding(.top, 8)
    }

    private func cell(_ i: Int, size: CGFloat) -> some View {
        let v = values[i]
        let given = puzzle.givens[i] != -1
        let wrong = showErrors && v != -1 && v != puzzle.solution[i]
        return ZStack {
            RoundedRectangle(cornerRadius: size * 0.15)
                .fill(given ? Color(.tertiarySystemFill) : Color(.secondarySystemBackground))
            if v != -1 {
                Image(systemName: v == 1 ? "sun.max.fill" : "moon.fill")
                    .font(.system(size: size * 0.5))
                    .foregroundStyle(wrong ? .red : (v == 1 ? .orange : .indigo))
            }
            if given {
                Image(systemName: "lock.fill").font(.system(size: size * 0.16)).foregroundStyle(.tertiary)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing).padding(size * 0.08)
            }
        }
        .padding(2)
        .frame(width: size, height: size)
        .contentShape(Rectangle())
        .onTapGesture {
            guard !given else { return }
            values[i] = values[i] == -1 ? 1 : (values[i] == 1 ? 0 : -1)
            if values == puzzle.solution { actions.solved() }
        }
    }

    /// Hint: fix the first wrong square, or fill the first empty one.
    private func hint() {
        guard let i = values.indices.first(where: { values[$0] != -1 && values[$0] != puzzle.solution[$0] })
                ?? values.firstIndex(of: -1) else { return }
        values[i] = puzzle.solution[i]
        if values == puzzle.solution { actions.solved() }
    }
}
