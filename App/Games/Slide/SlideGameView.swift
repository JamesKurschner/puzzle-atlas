import SwiftUI
import PuzzleKit

struct SlideGameView: View {
    let request: PuzzleRequest
    var body: some View {
        PuzzleLoader(request: request, generate: { SlideGenerator.generate(seed: $0, difficulty: $1) }) {
            SlidePlay(start: $0)
        }
    }
}

private struct SlidePlay: View {
    let start: SlidePuzzle
    @Environment(\.gameActions) private var actions
    @Environment(\.place) private var place
    @State private var puzzle: SlidePuzzle
    @State private var moves = 0
    @State private var hinted: Int?

    init(start: SlidePuzzle) {
        self.start = start
        _puzzle = State(initialValue: start)
    }

    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Text("Moves: \(moves)").monospacedDigit().foregroundStyle(.secondary)
                Spacer()
                Button("Restart", systemImage: "arrow.counterclockwise") {
                    puzzle = start; moves = 0; hinted = nil
                }
                .buttonStyle(.pill)
                HintButton { hint() }
            }
            .controlBar()
            SquareBoard(rows: puzzle.size, cols: puzzle.size) { size in
                ZStack {
                    ForEach(1..<(puzzle.size * puzzle.size), id: \.self) { value in
                        let i = puzzle.tiles.firstIndex(of: value)!
                        let home = value - 1 == i
                        Text("\(value)")
                            .font(.system(size: size * 0.4, weight: .bold, design: .rounded))
                            .frame(width: size - 6, height: size - 6)
                            .background((home ? place.theme.accent : place.theme.accent.opacity(0.6)).gradient,
                                        in: RoundedRectangle(cornerRadius: size * 0.18, style: .continuous))
                            .shadow(color: .black.opacity(0.2), radius: 2, y: 2)
                            .overlay {
                                if hinted == i {
                                    RoundedRectangle(cornerRadius: size * 0.15).strokeBorder(.yellow, lineWidth: 3)
                                }
                            }
                            .foregroundStyle(.white)
                            .position(x: (CGFloat(i % puzzle.size) + 0.5) * size, y: (CGFloat(i / puzzle.size) + 0.5) * size)
                            .onTapGesture { tap(i) }
                    }
                }
                .frame(width: size * CGFloat(puzzle.size), height: size * CGFloat(puzzle.size))
                .animation(.spring(duration: 0.18), value: puzzle.tiles)
            }
            Spacer(minLength: 0)
        }
        .padding(.top, 8)
        .sensoryFeedback(.impact(weight: .light), trigger: moves)
    }

    private func tap(_ i: Int) {
        if puzzle.slide(i) {
            moves += 1
            hinted = nil
            if puzzle.isSolved { actions.solved() }
        }
    }

    /// Hint: point at a neighbouring tile whose move brings the board closer to solved.
    private func hint() {
        let n = puzzle.size, g = puzzle.gap
        let neighbours = [g - n, g + n, g % n > 0 ? g - 1 : -1, g % n < n - 1 ? g + 1 : -1]
            .filter { $0 >= 0 && $0 < n * n }
        func distance(_ p: SlidePuzzle) -> Int {
            p.tiles.enumerated().reduce(0) { sum, item in
                guard item.element != 0 else { return sum }
                let target = item.element - 1
                return sum + abs(target / n - item.offset / n) + abs(target % n - item.offset % n)
            }
        }
        hinted = neighbours.min { a, b in
            var pa = puzzle; pa.slide(a)
            var pb = puzzle; pb.slide(b)
            return distance(pa) < distance(pb)
        }
    }
}
