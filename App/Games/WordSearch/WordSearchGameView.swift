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
    @Environment(\.place) private var place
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
            .controlBar()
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
                                .foregroundStyle(dragging.contains(p) ? Color.white : (colors[p] != nil ? Color.primary : Color.primary.opacity(0.85)))
                                .background {
                                    if hinted == p {
                                        Circle().strokeBorder(Color.red, lineWidth: 2.5)
                                    }
                                }
                        }
                    }
                }
            }
            .background {
                // Found words and the current drag are drawn as rounded highlighter strokes.
                ZStack {
                    ForEach(Array(puzzle.words.enumerated()), id: \.offset) { i, w in
                        if found.contains(w.word) {
                            stroke(w.cells, size: size).stroke(palette[i % palette.count].opacity(0.45),
                                                               style: StrokeStyle(lineWidth: size * 0.78, lineCap: .round))
                        }
                    }
                    if dragCells.count > 0 {
                        stroke(dragCells, size: size).stroke(place.theme.accent.opacity(0.8),
                                                             style: StrokeStyle(lineWidth: size * 0.82, lineCap: .round))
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
    }

    private func stroke(_ cells: [GridPoint], size: CGFloat) -> Path {
        Path { p in
            guard let a = cells.first, let b = cells.last else { return }
            p.move(to: CGPoint(x: (CGFloat(a.col) + 0.5) * size, y: (CGFloat(a.row) + 0.5) * size))
            p.addLine(to: CGPoint(x: (CGFloat(b.col) + 0.5) * size, y: (CGFloat(b.row) + 0.5) * size))
        }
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
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 96), spacing: 8)], spacing: 8) {
            ForEach(puzzle.words) { w in
                Text(w.word)
                    .font(.callout.weight(.semibold))
                    .strikethrough(found.contains(w.word))
                    .foregroundStyle(found.contains(w.word) ? .secondary : .primary)
            }
        }
        .padding(12)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .sensoryFeedback(.success, trigger: found.count)
    }
}
