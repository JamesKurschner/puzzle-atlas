import SwiftUI
import PuzzleKit

struct StarsGameView: View {
    let request: PuzzleRequest
    var body: some View {
        PuzzleLoader(request: request, generate: { StarsGenerator.generate(seed: $0, difficulty: $1) }) {
            StarsPlay(puzzle: $0)
        }
    }
}

private struct StarsPlay: View {
    enum Mark { case empty, dot, star }

    let puzzle: StarsPuzzle
    @Environment(\.gameActions) private var actions
    @State private var marks: [Mark]

    static let regionColors: [Color] = [
        Color(red: 0.98, green: 0.80, blue: 0.80), Color(red: 0.80, green: 0.90, blue: 0.98),
        Color(red: 0.82, green: 0.95, blue: 0.82), Color(red: 0.99, green: 0.93, blue: 0.75),
        Color(red: 0.90, green: 0.84, blue: 0.98), Color(red: 0.80, green: 0.95, blue: 0.94),
        Color(red: 0.99, green: 0.86, blue: 0.72), Color(red: 0.92, green: 0.92, blue: 0.86),
        Color(red: 0.96, green: 0.82, blue: 0.93),
    ]

    init(puzzle: StarsPuzzle) {
        self.puzzle = puzzle
        _marks = State(initialValue: Array(repeating: .empty, count: puzzle.size * puzzle.size))
    }

    private var n: Int { puzzle.size }
    private var stars: Set<Int> { Set(marks.indices.filter { marks[$0] == .star }) }

    /// Stars breaking a rule (same row, column or region, or touching).
    private var conflicts: Set<Int> {
        let s = Array(stars)
        var bad = Set<Int>()
        for (k, a) in s.enumerated() {
            for b in s[(k + 1)...] {
                let touching = abs(a / n - b / n) <= 1 && abs(a % n - b % n) <= 1
                if a / n == b / n || a % n == b % n || puzzle.regions[a] == puzzle.regions[b] || touching {
                    bad.insert(a); bad.insert(b)
                }
            }
        }
        return bad
    }

    var body: some View {
        VStack(spacing: 14) {
            HStack {
                Text("\(stars.count) of \(n) stars").monospacedDigit().foregroundStyle(.secondary)
                Spacer()
                Button("Clear", systemImage: "trash") { marks = Array(repeating: .empty, count: n * n) }
                    .buttonStyle(.bordered)
                HintButton { hint() }
            }
            Text("Tap once to mark ·, twice for a star").font(.caption).foregroundStyle(.secondary)
            let bad = conflicts
            SquareBoard(rows: n, cols: n) { size in
                ZStack {
                    VStack(spacing: 0) {
                        ForEach(0..<n, id: \.self) { r in
                            HStack(spacing: 0) {
                                ForEach(0..<n, id: \.self) { c in cell(r * n + c, size: size, bad: bad) }
                            }
                        }
                    }
                    borders(size: size).stroke(Color.primary, lineWidth: 2.5)
                }
            }
            Spacer(minLength: 0)
        }
        .padding(.top, 8)
        .sensoryFeedback(.selection, trigger: marks)
    }

    private func cell(_ i: Int, size: CGFloat, bad: Set<Int>) -> some View {
        ZStack {
            Rectangle().fill(Self.regionColors[puzzle.regions[i] % Self.regionColors.count])
            Rectangle().strokeBorder(Color.black.opacity(0.12), lineWidth: 0.5)
            switch marks[i] {
            case .star:
                Image(systemName: "star.fill").font(.system(size: size * 0.55))
                    .foregroundStyle(bad.contains(i) ? Color.red : Color.black.opacity(0.8))
            case .dot:
                Circle().fill(Color.black.opacity(0.35)).frame(width: size * 0.15)
            case .empty:
                EmptyView()
            }
        }
        .frame(width: size, height: size)
        .contentShape(Rectangle())
        .onTapGesture {
            marks[i] = switch marks[i] { case .empty: .dot; case .dot: .star; case .star: .empty }
            if puzzle.isSolved(stars) { actions.solved() }
        }
    }

    /// Thick lines between different regions.
    private func borders(size: CGFloat) -> Path {
        Path { p in
            p.addRect(CGRect(x: 0, y: 0, width: size * CGFloat(n), height: size * CGFloat(n)))
            for r in 0..<n {
                for c in 0..<n {
                    let x = CGFloat(c) * size, y = CGFloat(r) * size
                    if c + 1 < n, puzzle.region(r, c) != puzzle.region(r, c + 1) {
                        p.move(to: CGPoint(x: x + size, y: y)); p.addLine(to: CGPoint(x: x + size, y: y + size))
                    }
                    if r + 1 < n, puzzle.region(r, c) != puzzle.region(r + 1, c) {
                        p.move(to: CGPoint(x: x, y: y + size)); p.addLine(to: CGPoint(x: x + size, y: y + size))
                    }
                }
            }
        }
    }

    /// Hint: remove a wrong star, or place the next correct one.
    private func hint() {
        let correct = Set(puzzle.solution.enumerated().map { $0.offset * n + $0.element })
        if let wrong = stars.subtracting(correct).sorted().first {
            marks[wrong] = .dot
        } else if let missing = correct.subtracting(stars).sorted().first {
            marks[missing] = .star
        }
        if puzzle.isSolved(stars) { actions.solved() }
    }
}
