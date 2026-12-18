import SwiftUI
import PuzzleKit

struct ColorSortGameView: View {
    let request: PuzzleRequest
    var body: some View {
        PuzzleLoader(request: request, generate: { ColorSortGenerator.generate(seed: $0, difficulty: $1) }) {
            ColorSortPlay(start: $0)
        }
    }
}

private struct ColorSortPlay: View {
    let start: ColorSortState
    @Environment(\.gameActions) private var actions
    @State private var state: ColorSortState
    @State private var history: [ColorSortState] = []
    @State private var selected: Int?
    @State private var hint: (Int, Int)?
    @State private var stuck = false

    static let palette: [Color] = [.red, .blue, .yellow, .green, .purple, .orange, .pink, .cyan]

    init(start: ColorSortState) {
        self.start = start
        _state = State(initialValue: start)
    }

    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Button("Undo", systemImage: "arrow.uturn.backward") {
                    if let last = history.popLast() { state = last; selected = nil; hint = nil }
                }
                .disabled(history.isEmpty)
                Button("Restart", systemImage: "arrow.counterclockwise") {
                    state = start; history = []; selected = nil; hint = nil; stuck = false
                }
                Spacer()
                HintButton { findHint() }
            }
            .controlBar()
            .buttonStyle(.pill)
            if stuck {
                Text("No way forward from here. Try Undo or Restart.").font(.callout).foregroundStyle(.red)
            }
            let perRow = state.tubes.count > 6 ? (state.tubes.count + 1) / 2 : state.tubes.count
            VStack(spacing: 24) {
                ForEach(Array(stride(from: 0, to: state.tubes.count, by: perRow)), id: \.self) { rowStart in
                    HStack(spacing: 14) {
                        ForEach(rowStart..<min(rowStart + perRow, state.tubes.count), id: \.self) { i in
                            tube(i)
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .boardCard(padding: 16)
        }
        .padding(.top, 8)
        .sensoryFeedback(.impact(weight: .light), trigger: history.count)
    }

    private func tube(_ i: Int) -> some View {
        let balls = state.tubes[i]
        let isSelected = selected == i
        let isHint = hint.map { $0.0 == i || $0.1 == i } ?? false
        return VStack(spacing: 4) {
            ForEach((0..<state.capacity).reversed(), id: \.self) { k in
                Circle()
                    .fill(k < balls.count ? Self.palette[balls[k] % Self.palette.count].gradient : Color.clear.gradient)
                    .frame(width: 34, height: 34)
                    .offset(y: isSelected && k == balls.count - 1 ? -16 : 0)
            }
        }
        .padding(6)
        .background(
            UnevenRoundedRectangle(topLeadingRadius: 6, bottomLeadingRadius: 24, bottomTrailingRadius: 24, topTrailingRadius: 6)
                .fill(.white.opacity(isSelected ? 0.35 : 0.18))
        )
        .overlay(
            UnevenRoundedRectangle(topLeadingRadius: 6, bottomLeadingRadius: 24, bottomTrailingRadius: 24, topTrailingRadius: 6)
                .strokeBorder(isHint ? Color.yellow : Color.primary.opacity(0.35), lineWidth: isHint ? 3 : 2)
        )
        .animation(.spring(duration: 0.2), value: selected)
        .contentShape(Rectangle())
        .onTapGesture { tap(i) }
    }

    private func tap(_ i: Int) {
        guard let from = selected else {
            if !state.tubes[i].isEmpty { selected = i }
            return
        }
        selected = nil
        guard from != i, state.canMove(from: from, to: i) else {
            if from != i, !state.tubes[i].isEmpty { selected = i }
            return
        }
        history.append(state)
        state.move(from: from, to: i)
        hint = nil
        stuck = false
        if state.isSolved { actions.solved() }
    }

    private func findHint() {
        if let first = ColorSortSolver.solve(state, nodeLimit: 60_000)?.first {
            hint = first
            selected = nil
        } else {
            stuck = true
        }
    }
}
