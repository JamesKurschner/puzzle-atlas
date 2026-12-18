import SwiftUI
import PuzzleKit

struct CrosswordGameView: View {
    let request: PuzzleRequest
    @State private var model: CrosswordModel?

    var body: some View {
        Group {
            if let model {
                CrosswordBoard(model: model)
            } else {
                ProgressView("Building puzzle…").frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .task {
            let seed = request.seed, difficulty = request.difficulty
            let puzzle = await Task.detached(priority: .userInitiated) {
                CrosswordGenerator().generate(seed: seed, difficulty: difficulty)
            }.value
            model = CrosswordModel(puzzle: puzzle)
        }
    }
}

private struct CrosswordBoard: View {
    @Bindable var model: CrosswordModel
    @Environment(\.gameActions) private var actions
    @Environment(\.place) private var place
    @State private var showClues = false

    var body: some View {
        VStack(spacing: 10) {
            grid
            clueBar
            HStack {
                Button("Clues", systemImage: "list.bullet") { showClues = true }
                    .buttonStyle(.pill)
                Button("Check", systemImage: "checkmark") { model.checkAll() }
                    .buttonStyle(.pill)
                Spacer()
                HintButton { model.revealLetter(); checkSolved() }
            }
            .controlBar()
            LetterKeyboard(
                onLetter: { model.type($0); checkSolved() },
                onDelete: { model.deleteBackward() })
        }
        .padding(.bottom, 4)
        .sheet(isPresented: $showClues) {
            ClueListView(model: model) { showClues = false }
                .presentationDetents([.medium, .large])
        }
    }

    private func checkSolved() {
        if model.isSolved { actions.solved() }
    }

    private var grid: some View {
        let puzzle = model.puzzle
        let wordCells = Set(model.currentClue?.cells ?? [])
        return SquareBoard(rows: puzzle.rows, cols: puzzle.cols) { size in
            VStack(spacing: 0) {
                ForEach(0..<puzzle.rows, id: \.self) { r in
                    HStack(spacing: 0) {
                        ForEach(0..<puzzle.cols, id: \.self) { c in
                            let p = GridPoint(r, c)
                            CrosswordCell(
                                isOpen: puzzle.isOpen(p),
                                number: puzzle.numbers[p],
                                letter: model.entry(p),
                                isSelected: p == model.selected,
                                inWord: wordCells.contains(p),
                                isWrong: model.wrong.contains(p),
                                isRevealed: model.revealed.contains(p),
                                accent: place.theme.accent,
                                size: size)
                            .onTapGesture { model.tap(p) }
                        }
                    }
                }
            }
        }
        .frame(maxHeight: .infinity)
    }

    private var clueBar: some View {
        HStack(spacing: 8) {
            Button { model.moveClue(by: -1) } label: { Image(systemName: "chevron.left") }
            VStack(alignment: .leading, spacing: 2) {
                if let clue = model.currentClue {
                    Text("\(clue.number) \(clue.axis == .across ? "Across" : "Down")")
                        .font(.caption.bold()).foregroundStyle(place.theme.accent)
                    Text(clue.clue + " (\(clue.length))")
                        .font(.callout)
                        .lineLimit(2)
                        .minimumScaleFactor(0.8)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .contentShape(Rectangle())
            .onTapGesture { model.tap(model.selected) }
            Button { model.moveClue(by: 1) } label: { Image(systemName: "chevron.right") }
        }
        .padding(10)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay(alignment: .leading) {
            RoundedRectangle(cornerRadius: 2).fill(place.theme.accent).frame(width: 4).padding(.vertical, 10)
        }
    }
}

private struct CrosswordCell: View {
    let isOpen: Bool
    let number: Int?
    let letter: Character?
    let isSelected: Bool
    let inWord: Bool
    let isWrong: Bool
    let isRevealed: Bool
    let accent: Color
    let size: CGFloat

    var body: some View {
        ZStack(alignment: .topLeading) {
            Rectangle().fill(background)
            if isOpen {
                Rectangle().strokeBorder(Color.primary.opacity(0.35), lineWidth: 0.5)
                if let number {
                    Text("\(number)")
                        .font(.system(size: size * 0.26, weight: .medium))
                        .padding(.leading, size * 0.06)
                        .padding(.top, size * 0.02)
                        .foregroundStyle(.secondary)
                }
                if let letter {
                    Text(String(letter))
                        .font(.system(size: size * 0.58, weight: .semibold, design: .rounded))
                        .foregroundStyle(isWrong ? .red : (isRevealed ? accent : .primary))
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .offset(y: size * 0.05)
                }
                if isWrong {
                    Path { p in
                        p.move(to: CGPoint(x: size * 0.15, y: size * 0.85))
                        p.addLine(to: CGPoint(x: size * 0.85, y: size * 0.15))
                    }
                    .stroke(.red.opacity(0.5), lineWidth: 1)
                }
            }
        }
        .frame(width: size, height: size)
        .accessibilityLabel(isOpen ? (letter.map { String($0) } ?? "empty") : "block")
    }

    private var background: Color {
        guard isOpen else { return Color.black.opacity(0.78) }
        if isSelected { return accent.opacity(0.55) }
        if inWord { return accent.opacity(0.2) }
        return Color(.systemBackground)
    }
}

private struct ClueListView: View {
    let model: CrosswordModel
    let close: () -> Void

    var body: some View {
        NavigationStack {
            List {
                section("Across", model.puzzle.across)
                section("Down", model.puzzle.down)
            }
            .navigationTitle("Clues")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { Button("Done", action: close) }
        }
    }

    private func section(_ title: String, _ clues: [CrosswordClue]) -> some View {
        Section(title) {
            ForEach(clues) { clue in
                let done = clue.cells.allSatisfy { model.entry($0) != nil }
                Button {
                    model.select(clue)
                    close()
                } label: {
                    HStack(alignment: .firstTextBaseline) {
                        Text("\(clue.number)").bold().frame(width: 28, alignment: .leading)
                        Text(clue.clue).foregroundStyle(done ? .secondary : .primary)
                        Spacer()
                        Text("\(clue.length)").font(.caption).foregroundStyle(.tertiary)
                    }
                }
                .tint(.primary)
            }
        }
    }
}
