import SwiftUI
import PuzzleKit

struct SudokuGameView: View {
    let request: PuzzleRequest

    var body: some View {
        PuzzleLoader(request: request, generate: { SudokuGenerator.generate(seed: $0, difficulty: $1) }) {
            SudokuBoard(puzzle: $0)
        }
    }
}

private struct SudokuBoard: View {
    let puzzle: Sudoku
    @Environment(\.gameActions) private var actions
    @Environment(\.place) private var place
    @State private var values: [Int]
    @State private var notes: [Set<Int>] = Array(repeating: [], count: 81)
    @State private var selected: Int?
    @State private var notesMode = false
    @State private var mistakes = 0

    init(puzzle: Sudoku) {
        self.puzzle = puzzle
        _values = State(initialValue: puzzle.givens)
    }

    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Text("Mistakes: \(mistakes)").foregroundStyle(.secondary)
                Spacer()
                HintButton { revealHint() }
            }
            .controlBar()
            grid
            controls
            numberPad
            Spacer(minLength: 0)
        }
        .padding(.top, 8)
    }

    private var grid: some View {
        SquareBoard(rows: 9, cols: 9) { size in
            ZStack {
                VStack(spacing: 0) {
                    ForEach(0..<9, id: \.self) { r in
                        HStack(spacing: 0) {
                            ForEach(0..<9, id: \.self) { c in
                                cellView(Sudoku.index(r, c), size: size)
                            }
                        }
                    }
                }
                // Thick 3×3 box lines.
                Path { path in
                    for k in 0...3 {
                        let x = CGFloat(k) * size * 3
                        path.move(to: CGPoint(x: x, y: 0)); path.addLine(to: CGPoint(x: x, y: size * 9))
                        path.move(to: CGPoint(x: 0, y: x)); path.addLine(to: CGPoint(x: size * 9, y: x))
                    }
                }
                .stroke(Color.primary, lineWidth: 2)
            }
        }
    }

    private func cellView(_ i: Int, size: CGFloat) -> some View {
        let v = values[i]
        let given = puzzle.isGiven(i)
        let wrong = v != 0 && v != puzzle.solution[i]
        let sel = selected.map { values[$0] } ?? 0
        let highlight: Color = {
            guard let s = selected else { return .clear }
            if s == i { return place.theme.accent.opacity(0.45) }
            if v != 0 && v == sel { return place.theme.accent.opacity(0.25) }
            if Sudoku.peers(of: s).contains(i) { return place.theme.accent.opacity(0.1) }
            return .clear
        }()
        return ZStack {
            Rectangle().fill(Color(.systemBackground))
            Rectangle().fill(highlight)
            Rectangle().strokeBorder(Color.primary.opacity(0.2), lineWidth: 0.5)
            if v != 0 {
                Text("\(v)")
                    .font(.system(size: size * 0.6, weight: given ? .bold : .regular, design: .rounded))
                    .foregroundStyle(given ? Color.primary : (wrong ? Color.red : place.theme.accent))
            } else if !notes[i].isEmpty {
                VStack(spacing: 0) {
                    ForEach(0..<3, id: \.self) { nr in
                        HStack(spacing: 0) {
                            ForEach(1...3, id: \.self) { nc in
                                let n = nr * 3 + nc
                                Text(notes[i].contains(n) ? "\(n)" : " ")
                                    .font(.system(size: size * 0.24))
                                    .frame(width: size / 3, height: size / 3)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
            }
        }
        .frame(width: size, height: size)
        .contentShape(Rectangle())
        .onTapGesture { selected = i }
    }

    private var controls: some View {
        HStack(spacing: 24) {
            Button { erase() } label: { Label("Erase", systemImage: "eraser") }
            Toggle(isOn: $notesMode) { Label("Notes", systemImage: "pencil") }
                .toggleStyle(.button)
        }
        .buttonStyle(.pill)
    }

    private var numberPad: some View {
        HStack(spacing: 6) {
            ForEach(1...9, id: \.self) { n in
                let remaining = 9 - values.filter { $0 == n }.count
                Button { enter(n) } label: {
                    VStack(spacing: 0) {
                        Text("\(n)").font(.title2.weight(.semibold))
                        Text("\(max(0, remaining))").font(.caption2).foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity, minHeight: 56)
                    .foregroundStyle(.primary)
                }
                .buttonStyle(.key)
                .opacity(remaining <= 0 ? 0.3 : 1)
            }
        }
    }

    private func enter(_ n: Int) {
        guard let i = selected, !puzzle.isGiven(i) else { return }
        if notesMode {
            if notes[i].contains(n) { notes[i].remove(n) } else { notes[i].insert(n) }
            return
        }
        values[i] = n
        notes[i] = []
        if n != puzzle.solution[i] {
            mistakes += 1
        } else {
            for p in Sudoku.peers(of: i) { notes[p].remove(n) }
        }
        if values == puzzle.solution { actions.solved() }
    }

    private func erase() {
        guard let i = selected, !puzzle.isGiven(i) else { return }
        values[i] = 0
        notes[i] = []
    }

    private func revealHint() {
        let target: Int? = {
            if let s = selected, values[s] != puzzle.solution[s] { return s }
            return (0..<81).first { values[$0] != puzzle.solution[$0] }
        }()
        guard let i = target else { return }
        values[i] = puzzle.solution[i]
        notes[i] = []
        selected = i
        if values == puzzle.solution { actions.solved() }
    }
}
