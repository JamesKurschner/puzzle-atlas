import SwiftUI
import PuzzleKit

struct MinesGameView: View {
    let request: PuzzleRequest
    var body: some View {
        PuzzleLoader(request: request, generate: { MinesGenerator.generate(seed: $0, difficulty: $1) }) {
            MinesPlay(board: $0)
        }
    }
}

private struct MinesPlay: View {
    let board: MinesBoard
    @Environment(\.gameActions) private var actions
    @State private var revealed: Set<GridPoint>
    @State private var flags: Set<GridPoint> = []
    @State private var flagMode = false
    @State private var exploded: GridPoint?

    init(board: MinesBoard) {
        self.board = board
        _revealed = State(initialValue: board.opening)
    }

    var body: some View {
        VStack(spacing: 14) {
            HStack {
                Picker("Mode", selection: $flagMode) {
                    Image(systemName: "hand.tap").tag(false)
                    Image(systemName: "flag.fill").tag(true)
                }
                .pickerStyle(.segmented)
                .frame(width: 140)
                Text("\(board.mines.count - flags.count) left").monospacedDigit().foregroundStyle(.secondary)
                Spacer()
                HintButton { hint() }
            }
            .controlBar()
            if exploded != nil {
                HStack {
                    Text("Boom! You hit a mine.").bold()
                    Spacer()
                    Button("Try again") { reset() }.buttonStyle(.pillProminent).tint(.red)
                }
            }
            SquareBoard(rows: board.rows, cols: board.cols) { size in
                VStack(spacing: 0) {
                    ForEach(0..<board.rows, id: \.self) { r in
                        HStack(spacing: 0) {
                            ForEach(0..<board.cols, id: \.self) { c in
                                cell(GridPoint(r, c), size: size)
                            }
                        }
                    }
                }
            }
            Spacer(minLength: 0)
        }
        .padding(.top, 8)
        .disabled(false)
    }

    private func cell(_ p: GridPoint, size: CGFloat) -> some View {
        let open = revealed.contains(p)
        let n = board.count(p)
        return ZStack {
            RoundedRectangle(cornerRadius: size * 0.14, style: .continuous)
                .fill(open ? AnyShapeStyle(Color(.systemBackground).opacity(0.9))
                           : AnyShapeStyle(((p.row + p.col) % 2 == 0 ? Color(hex: 0x7BC67E) : Color(hex: 0x6AB86E)).gradient))
                .shadow(color: .black.opacity(open ? 0 : 0.15), radius: 1, y: 1)
                .padding(1)
            if open && board.isMine(p) {
                Image(systemName: "burst.fill").foregroundStyle(p == exploded ? .red : .primary)
            } else if open && n > 0 {
                Text("\(n)").font(.system(size: size * 0.55, weight: .bold, design: .rounded))
                    .foregroundStyle(numberColor(n))
            } else if !open && flags.contains(p) {
                Image(systemName: "flag.fill").foregroundStyle(.red).font(.system(size: size * 0.45))
            }
        }
        .frame(width: size, height: size)
        .contentShape(Rectangle())
        .onTapGesture { tap(p) }
        .onLongPressGesture { toggleFlag(p) }
    }

    private func numberColor(_ n: Int) -> Color {
        [.blue, .green, .red, .purple, .orange, .teal, .brown, .gray][min(n, 8) - 1]
    }

    private func tap(_ p: GridPoint) {
        guard exploded == nil else { return }
        if flagMode { toggleFlag(p); return }
        guard !flags.contains(p) else { return }
        if revealed.contains(p) {
            // Tap an opened number with all its flags placed to clear the rest around it.
            let around = board.neighbors(p)
            guard board.count(p) > 0, around.filter(flags.contains).count == board.count(p) else { return }
            for q in around where !flags.contains(q) && !revealed.contains(q) { open(q) }
        } else {
            open(p)
        }
        checkWin()
    }

    private func open(_ p: GridPoint) {
        if board.isMine(p) {
            exploded = p
            revealed.formUnion(board.mines)
        } else {
            revealed.formUnion(board.flood(from: p))
        }
    }

    private func toggleFlag(_ p: GridPoint) {
        guard !revealed.contains(p), exploded == nil else { return }
        if flags.contains(p) { flags.remove(p) } else { flags.insert(p) }
    }

    private func checkWin() {
        guard exploded == nil else { return }
        if revealed.count == board.safeCellCount {
            flags = board.mines
            actions.solved()
        }
    }

    /// Hint: safely open one hidden square next to what's already uncovered.
    private func hint() {
        guard exploded == nil else { return }
        let frontier = revealed.flatMap { board.neighbors($0) }
            .filter { !revealed.contains($0) && !board.isMine($0) }
        let pick = frontier.sorted { ($0.row, $0.col) < ($1.row, $1.col) }.first
        guard let p = pick else { return }
        flags.remove(p)
        open(p)
        checkWin()
    }

    private func reset() {
        revealed = board.opening
        flags = []
        exploded = nil
    }
}
