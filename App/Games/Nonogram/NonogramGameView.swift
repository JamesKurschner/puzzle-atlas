import SwiftUI
import PuzzleKit

struct NonogramGameView: View {
    let request: PuzzleRequest

    var body: some View {
        PuzzleLoader(request: request, generate: { NonogramGenerator.generate(seed: $0, difficulty: $1) }) {
            NonogramBoard(puzzle: $0)
        }
    }
}

private struct NonogramBoard: View {
    enum Mark { case empty, filled, crossed }

    let puzzle: Nonogram
    @Environment(\.gameActions) private var actions
    @Environment(\.place) private var place
    @State private var marks: [[Mark]]
    @State private var crossMode = false
    @State private var paint: Mark?          // what the current drag is painting
    @State private var lastPainted: GridPoint?

    init(puzzle: Nonogram) {
        self.puzzle = puzzle
        _marks = State(initialValue: Array(repeating: Array(repeating: .empty, count: puzzle.size), count: puzzle.size))
    }

    private var n: Int { puzzle.size }
    private var maxRowClues: Int { puzzle.rowClues.map(\.count).max() ?? 1 }
    private var maxColClues: Int { puzzle.colClues.map(\.count).max() ?? 1 }

    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Picker("Mode", selection: $crossMode) {
                    Image(systemName: "square.fill").tag(false)
                    Image(systemName: "xmark").tag(true)
                }
                .pickerStyle(.segmented)
                .frame(width: 140)
                Spacer()
                HintButton { revealHint() }
            }
            .controlBar()
            board
            Spacer(minLength: 0)
        }
        .padding(.top, 8)
    }

    private var board: some View {
        let totalCols = n + maxRowClues
        let totalRows = n + maxColClues
        return SquareBoard(rows: totalRows, cols: totalCols) { size in
            VStack(spacing: 0) {
                // Column clues
                HStack(alignment: .bottom, spacing: 0) {
                    Color.clear.frame(width: size * CGFloat(maxRowClues), height: size * CGFloat(maxColClues))
                    ForEach(0..<n, id: \.self) { c in
                        VStack(spacing: 0) {
                            ForEach(Array(puzzle.colClues[c].enumerated()), id: \.offset) { _, v in
                                Text("\(v)").font(.system(size: size * 0.5, weight: .semibold))
                                    .frame(width: size, height: size)
                                    .foregroundStyle(columnDone(c) ? .secondary : .primary)
                            }
                        }
                        .frame(width: size, height: size * CGFloat(maxColClues), alignment: .bottom)
                        .background(c % 2 == 0 ? place.theme.accent.opacity(0.08) : .clear)
                    }
                }
                HStack(spacing: 0) {
                    // Row clues
                    VStack(spacing: 0) {
                        ForEach(0..<n, id: \.self) { r in
                            HStack(spacing: 0) {
                                ForEach(Array(puzzle.rowClues[r].enumerated()), id: \.offset) { _, v in
                                    Text("\(v)").font(.system(size: size * 0.5, weight: .semibold))
                                        .frame(width: size, height: size)
                                        .foregroundStyle(rowDone(r) ? .secondary : .primary)
                                }
                            }
                            .frame(width: size * CGFloat(maxRowClues), height: size, alignment: .trailing)
                            .background(r % 2 == 0 ? place.theme.accent.opacity(0.08) : .clear)
                        }
                    }
                    cells(size: size)
                }
            }
        }
    }

    private func cells(size: CGFloat) -> some View {
        VStack(spacing: 0) {
            ForEach(0..<n, id: \.self) { r in
                HStack(spacing: 0) {
                    ForEach(0..<n, id: \.self) { c in
                        ZStack {
                            Rectangle().fill(marks[r][c] == .filled ? place.theme.accent : Color(.systemBackground))
                            Rectangle().strokeBorder(Color.primary.opacity(0.25), lineWidth: 0.5)
                            if marks[r][c] == .crossed {
                                Image(systemName: "xmark").font(.system(size: size * 0.45)).foregroundStyle(.secondary)
                            }
                        }
                        .frame(width: size, height: size)
                    }
                }
            }
        }
        .overlay {
            // 5×5 guide lines
            Path { p in
                for k in stride(from: 5, to: n, by: 5) {
                    let x = CGFloat(k) * size
                    p.move(to: CGPoint(x: x, y: 0)); p.addLine(to: CGPoint(x: x, y: size * CGFloat(n)))
                    p.move(to: CGPoint(x: 0, y: x)); p.addLine(to: CGPoint(x: size * CGFloat(n), y: x))
                }
            }
            .stroke(Color.primary.opacity(0.6), lineWidth: 1.5)
        }
        .contentShape(Rectangle())
        .gesture(
            DragGesture(minimumDistance: 0)
                .onChanged { value in
                    let r = Int(value.location.y / size), c = Int(value.location.x / size)
                    guard r >= 0, r < n, c >= 0, c < n else { return }
                    let p = GridPoint(r, c)
                    if paint == nil {
                        let target: Mark = crossMode ? .crossed : .filled
                        paint = marks[r][c] == target ? .empty : target
                    }
                    if lastPainted != p, let paint {
                        marks[r][c] = paint
                        lastPainted = p
                    }
                }
                .onEnded { _ in
                    paint = nil
                    lastPainted = nil
                    checkSolved()
                }
        )
    }

    private func filled(_ r: Int) -> [Bool] { marks[r].map { $0 == .filled } }
    private func rowDone(_ r: Int) -> Bool { Nonogram.runs(filled(r)) == puzzle.rowClues[r] }
    private func columnDone(_ c: Int) -> Bool {
        Nonogram.runs((0..<n).map { marks[$0][c] == .filled }) == puzzle.colClues[c]
    }

    private func checkSolved() {
        if puzzle.isSolved(by: (0..<n).map(filled)) {
            // Tidy up: cross out the remaining squares.
            for r in 0..<n { for c in 0..<n where marks[r][c] != .filled { marks[r][c] = .crossed } }
            actions.solved()
        }
    }

    /// Hint: fixes the first square that is wrong (a missing fill, or a fill that shouldn't be there).
    private func revealHint() {
        for r in 0..<n {
            for c in 0..<n {
                let shouldFill = puzzle.solution[r][c]
                let isFilled = marks[r][c] == .filled
                if shouldFill != isFilled {
                    marks[r][c] = shouldFill ? .filled : .crossed
                    checkSolved()
                    return
                }
            }
        }
    }
}
