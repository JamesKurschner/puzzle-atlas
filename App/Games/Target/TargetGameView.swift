import SwiftUI
import PuzzleKit

struct TargetGameView: View {
    let request: PuzzleRequest
    var body: some View {
        PuzzleLoader(request: request, generate: { TargetGenerator.generate(seed: $0, difficulty: $1) }) {
            TargetPlay(puzzle: $0)
        }
    }
}

private struct TargetPlay: View {
    struct Tile: Identifiable, Equatable { let id = UUID(); let value: Int }

    let puzzle: TargetPuzzle
    @Environment(\.gameActions) private var actions
    @State private var tiles: [Tile]
    @State private var history: [[Tile]] = []
    @State private var first: Tile.ID?
    @State private var op: String?
    @State private var showSolution = false
    @State private var message: String?

    init(puzzle: TargetPuzzle) {
        self.puzzle = puzzle
        _tiles = State(initialValue: puzzle.numbers.map { Tile(value: $0) })
    }

    var body: some View {
        VStack(spacing: 22) {
            HStack {
                Spacer()
                HintButton { showSolution = true }
            }
            .controlBar()
            VStack(spacing: 4) {
                Text("TARGET").font(.caption.bold()).foregroundStyle(.secondary)
                Text("\(puzzle.target)").font(.system(size: 64, weight: .heavy, design: .rounded)).foregroundStyle(.primary)
                    .contentTransition(.numericText())
                Capsule().fill(.tint).frame(width: 60, height: 5)
            }
            .frame(maxWidth: .infinity)
            .boardCard(padding: 14)
            if showSolution {
                Text("One way: \(puzzle.solution)").font(.callout.monospaced()).padding(8)
                    .background(Color.yellow.opacity(0.25), in: RoundedRectangle(cornerRadius: 8))
            }
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 3), spacing: 10) {
                ForEach(tiles) { tile in
                    Button { pick(tile) } label: {
                        Text("\(tile.value)")
                            .font(.title.bold().monospacedDigit())
                            .frame(maxWidth: .infinity, minHeight: 64)
                            .foregroundStyle(first == tile.id ? .white : .primary)
                    }
                    .buttonStyle(.key(first == tile.id ? Color.orange : Color(.systemBackground)))
                    .transition(.scale.combined(with: .opacity))
                }
            }
            HStack(spacing: 10) {
                ForEach(["+", "−", "×", "÷"], id: \.self) { o in
                    Button { if first != nil { op = o } } label: {
                        Text(o).font(.title.bold()).frame(maxWidth: .infinity, minHeight: 54)
                            .foregroundStyle(op == o ? .white : .primary)
                    }
                    .buttonStyle(.key(op == o ? Color.indigo : Color(.secondarySystemBackground)))
                }
            }
            if let message { Text(message).font(.callout).foregroundStyle(.red) }
            HStack {
                Button("Undo", systemImage: "arrow.uturn.backward") {
                    if let last = history.popLast() { tiles = last; first = nil; op = nil }
                }
                .disabled(history.isEmpty)
                Button("Reset", systemImage: "arrow.counterclockwise") {
                    tiles = puzzle.numbers.map { Tile(value: $0) }; history = []; first = nil; op = nil
                }
            }
            .buttonStyle(.pill)
            Spacer(minLength: 0)
        }
        .padding(.top, 8)
    }

    private func pick(_ tile: Tile) {
        message = nil
        guard let firstID = first, let op, firstID != tile.id,
              let a = tiles.first(where: { $0.id == firstID }) else {
            first = (first == tile.id) ? nil : tile.id
            self.op = nil
            return
        }
        let b = tile.value
        let result: Int?
        switch op {
        case "+": result = a.value + b
        case "−": result = a.value - b > 0 ? a.value - b : nil
        case "×": result = a.value * b
        default: result = (b != 0 && a.value % b == 0) ? a.value / b : nil
        }
        guard let value = result else {
            message = op == "÷" ? "That doesn't divide evenly." : "Results must stay above zero."
            return
        }
        history.append(tiles)
        tiles.removeAll { $0.id == firstID || $0.id == tile.id }
        let new = Tile(value: value)
        tiles.append(new)
        first = new.id
        self.op = nil
        if value == puzzle.target { actions.solved() }
    }
}
