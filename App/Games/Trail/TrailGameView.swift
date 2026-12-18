import SwiftUI
import PuzzleKit

struct TrailGameView: View {
    let request: PuzzleRequest
    var body: some View {
        PuzzleLoader(request: request, generate: { TrailGenerator.generate(seed: $0, difficulty: $1) }) {
            TrailPlay(puzzle: $0)
        }
    }
}

private struct TrailPlay: View {
    let puzzle: TrailPuzzle
    @Environment(\.gameActions) private var actions
    @Environment(\.place) private var place
    @State private var values: [Int]

    init(puzzle: TrailPuzzle) {
        self.puzzle = puzzle
        _values = State(initialValue: puzzle.givens)
    }

    /// Highest k such that 1...k form an unbroken trail.
    private var chainEnd: Int {
        var pos: [Int: Int] = [:]
        for (i, v) in values.enumerated() where v > 0 { pos[v] = i }
        guard pos[1] != nil else { return 0 }
        var k = 1
        while let a = pos[k], let b = pos[k + 1], adjacent(a, b) { k += 1 }
        return k
    }

    private func adjacent(_ a: Int, _ b: Int) -> Bool {
        abs(a / puzzle.cols - b / puzzle.cols) <= 1 && abs(a % puzzle.cols - b % puzzle.cols) <= 1 && a != b
    }

    var body: some View {
        let end = chainEnd
        let endCell = values.firstIndex(of: end)
        VStack(spacing: 14) {
            HStack {
                Text("Next: \(min(end + 1, puzzle.count))").font(.headline.monospacedDigit())
                Spacer()
                Button("Clear", systemImage: "trash") { values = puzzle.givens }.buttonStyle(.pill)
                HintButton { hint() }
            }
            .controlBar()
            Text("Tap a square next to \(end) to place \(min(end + 1, puzzle.count)). Tap your own number to erase back to it.")
                .captionChip()
            SquareBoard(rows: puzzle.rows, cols: puzzle.cols) { size in
                VStack(spacing: 0) {
                    ForEach(0..<puzzle.rows, id: \.self) { r in
                        HStack(spacing: 0) {
                            ForEach(0..<puzzle.cols, id: \.self) { c in
                                let i = r * puzzle.cols + c
                                let v = values[i]
                                let given = puzzle.givens[i] != 0
                                let inChain = v > 0 && v <= end
                                let canPlace = v == 0 && endCell.map { adjacent($0, i) } == true
                                ZStack {
                                    RoundedRectangle(cornerRadius: size * 0.15)
                                        .fill(i == endCell ? place.theme.accent.opacity(0.55)
                                              : inChain ? place.theme.accent.opacity(0.2)
                                              : canPlace ? Color.yellow.opacity(0.2) : Theme.card)
                                    if v > 0 {
                                        Text("\(v)")
                                            .font(.system(size: size * 0.42, weight: given ? .heavy : .medium, design: .rounded))
                                            .foregroundStyle(given ? Theme.ink : .primary)
                                    }
                                }
                                .padding(2)
                                .frame(width: size, height: size)
                                .onTapGesture { tap(i) }
                            }
                        }
                    }
                }
            }
            Spacer(minLength: 0)
        }
        .padding(.top, 8)
        .sensoryFeedback(.selection, trigger: values)
    }

    private func tap(_ i: Int) {
        let end = chainEnd
        if values[i] == 0 {
            guard let endCell = values.firstIndex(of: end), adjacent(endCell, i), end < puzzle.count else { return }
            // The next number may already be a given elsewhere; then this square can't take it.
            guard !puzzle.givens.contains(end + 1) else { return }
            values[i] = end + 1
        } else if puzzle.givens[i] == 0 {
            let cut = values[i]
            for k in values.indices where puzzle.givens[k] == 0 && values[k] >= cut { values[k] = 0 }
        }
        if puzzle.isSolved(values) { actions.solved() }
    }

    /// Hint: undo anything off the known route, then place the next number.
    private func hint() {
        for k in values.indices where puzzle.givens[k] == 0 && values[k] != 0 && values[k] != puzzle.solution[k] { values[k] = 0 }
        let end = chainEnd
        if end < puzzle.count, let i = puzzle.solution.firstIndex(of: end + 1), values[i] == 0 {
            values[i] = end + 1
        }
        if puzzle.isSolved(values) { actions.solved() }
    }
}
