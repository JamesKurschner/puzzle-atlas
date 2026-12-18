import SwiftUI
import PuzzleKit

struct WordSearchGameView: View {
    let request: PuzzleRequest

    var body: some View {
        PuzzleLoader(request: request, generate: { WordSearchGenerator.generate(seed: $0, difficulty: $1) }) {
            WordSearchBoard(puzzle: $0)
        }
    }
}

private struct WordSearchBoard: View {
    let puzzle: WordSearch
    @Environment(\.gameActions) private var actions
    @State private var found: Set<String> = []
    @State private var dragStart: GridPoint?
    @State private var dragCells: [GridPoint] = []
    @State private var hinted: GridPoint?

    private let palette: [Color] = [.teal, .orange, .pink, .purple, .green, .blue, .red, .mint, .indigo, .brown, .cyan, .yellow]

    var body: some View {
        VStack(spacing: 14) {
            HStack {
                Label(puzzle.theme, systemImage: "tag").font(.headline).foregroundStyle(.teal)
                Spacer()
                Text("\(found.count)/\(puzzle.words.count)").monospacedDigit().foregroundStyle(.secondary)
                HintButton { revealHint() }
            }
            board
            wordList
            Spacer(minLength: 0)
        }
        .padding(.top, 8)
    }

    private var foundColor: [GridPoint: Color] {
        var map: [GridPoint: Color] = [:]
        for (i, w) in puzzle.words.enumerated() where found.contains(w.word) {
            for p in w.cells { map[p] = palette[i % palette.count] }
        }
        return map
    }

    private var board: some View {
        let colors = foundColor
        let dragging = Set(dragCells)
        return SquareBoard(rows: puzzle.size, cols: puzzle.size) { size in
            VStack(spacing: 0) {
                ForEach(0..<puzzle.size, id: \.self) { r in
                    HStack(spacing: 0) {
                        ForEach(0..<puzzle.size, id: \.self) { c in
                            let p = GridPoint(r, c)
                            Text(puzzle.grid[r][c])
                                .font(.system(size: size * 0.55, weight: .semibold, design: .rounded))
                                .frame(width: size, height: size)
                                .background {
                                    if dragging.contains(p) {
                                        Circle().fill(Color.yellow.opacity(0.7))
                                    } else if let color = colors[p] {
                                        Circle().fill(color.opacity(0.45))
                                    } else if hinted == p {
                                        Circle().strokeBorder(Color.red, lineWidth: 2)
                                    }
                                }
                        }
                    }
                }
            }
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { value in
                        let start = cell(at: value.startLocation, size: size)
                        let end = cell(at: value.location, size: size)
                        dragStart = start
                        dragCells = WordSearch.line(from: start, to: end) ?? [start]
                    }
                    .onEnded { _ in finishDrag() }
            )
        }
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 12))
    }

    private func cell(at point: CGPoint, size: CGFloat) -> GridPoint {
        let r = min(puzzle.size - 1, max(0, Int(point.y / size)))
        let c = min(puzzle.size - 1, max(0, Int(point.x / size)))
        return GridPoint(r, c)
    }

    private func finishDrag() {
        defer { dragCells = []; dragStart = nil }
        guard let a = dragCells.first, let b = dragCells.last,
              let word = puzzle.match(from: a, to: b), !found.contains(word.word) else { return }
        found.insert(word.word)
        if hinted.map({ word.cells.contains($0) }) == true { hinted = nil }
        if found.count == puzzle.words.count { actions.solved() }
    }

    private func revealHint() {
        guard let word = puzzle.words.first(where: { !found.contains($0.word) }) else { return }
        hinted = word.cells.first
    }

    private var wordList: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 100), spacing: 8)], spacing: 8) {
            ForEach(puzzle.words) { w in
                Text(w.word)
                    .font(.callout.weight(.medium))
                    .strikethrough(found.contains(w.word))
                    .foregroundStyle(found.contains(w.word) ? .secondary : .primary)
            }
        }
        .sensoryFeedback(.success, trigger: found.count)
    }
}
