import SwiftUI
import PuzzleKit

struct CipherGameView: View {
    let request: PuzzleRequest
    var body: some View {
        PuzzleLoader(request: request, generate: { CryptogramGenerator.generate(seed: $0, difficulty: $1) }) {
            CipherPlay(puzzle: $0)
        }
    }
}

private struct CipherPlay: View {
    let puzzle: Cryptogram
    @Environment(\.gameActions) private var actions
    /// Player's guesses: code letter -> plain letter.
    @State private var guesses: [String: String]
    @State private var selectedCode: String?

    init(puzzle: Cryptogram) {
        self.puzzle = puzzle
        var start: [String: String] = [:]
        for plain in puzzle.revealed { if let code = puzzle.cipher[plain] { start[code] = plain } }
        _guesses = State(initialValue: start)
        _selectedCode = State(initialValue: puzzle.encoded.first { $0.isLetter && start[String($0)] == nil }.map { String($0) })
    }

    private var lockedCodes: Set<String> { Set(puzzle.revealed.compactMap { puzzle.cipher[$0] }) }

    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Label("Theme: \(puzzle.category)", systemImage: "lock.open").font(.callout).foregroundStyle(.secondary)
                Spacer()
                HintButton { hint() }
            }
            .controlBar()
            ScrollView {
                FlowLayout(spacing: 14) {
                    ForEach(Array(puzzle.encoded.split(separator: " ").enumerated()), id: \.offset) { _, word in
                        HStack(spacing: 3) {
                            ForEach(Array(word.enumerated()), id: \.offset) { _, ch in
                                letterCell(String(ch))
                            }
                        }
                    }
                }
                .padding(.vertical)
                .frame(maxWidth: .infinity)
            }
            .boardCard(padding: 12)
            LetterKeyboard(onLetter: { type(String($0)) }, onDelete: { type(nil) })
        }
        .padding(.top, 8)
    }

    @ViewBuilder
    private func letterCell(_ code: String) -> some View {
        if code.first?.isLetter == true {
            let guess = guesses[code]
            let isSelected = selectedCode == code
            let duplicate = guess.map { g in guesses.filter { $0.value == g }.count > 1 } ?? false
            VStack(spacing: 2) {
                Text(guess ?? " ")
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundStyle(lockedCodes.contains(code) ? Theme.ink : (duplicate ? .red : .primary))
                    .frame(width: 26, height: 30)
                    .background(isSelected ? AnyShapeStyle(.tint.opacity(0.35)) : AnyShapeStyle(Color(.systemBackground)), in: RoundedRectangle(cornerRadius: 6, style: .continuous))
                Rectangle().frame(width: 22, height: 1.5).foregroundStyle(.secondary)
                Text(code).font(.caption2.monospaced()).foregroundStyle(.secondary)
            }
            .onTapGesture { if !lockedCodes.contains(code) { selectedCode = code } }
        } else {
            Text(code).font(.title3.bold()).frame(height: 30, alignment: .bottom)
        }
    }

    private func type(_ letter: String?) {
        guard let code = selectedCode, !lockedCodes.contains(code) else { return }
        guesses[code] = letter
        if letter != nil { selectNextEmpty(after: code) }
        checkSolved()
    }

    private func selectNextEmpty(after code: String) {
        let codes = puzzle.encoded.compactMap { $0.isLetter ? String($0) : nil }
        let start = codes.firstIndex(of: code) ?? 0
        let ordered = codes[start...] + codes[..<start]
        selectedCode = ordered.first { guesses[$0] == nil } ?? selectedCode
    }

    private func checkSolved() {
        let decoder = puzzle.decoder
        let codes = Set(puzzle.encoded.compactMap { $0.isLetter ? String($0) : nil })
        if codes.allSatisfy({ guesses[$0] == decoder[$0] }) { actions.solved() }
    }

    /// Hint: fix the selected letter if it's wrong or empty, else the first wrong one.
    private func hint() {
        let decoder = puzzle.decoder
        let codes = puzzle.encoded.compactMap { $0.isLetter ? String($0) : nil }
        let target = selectedCode.flatMap { guesses[$0] != decoder[$0] ? $0 : nil }
            ?? codes.first { guesses[$0] != decoder[$0] }
        guard let code = target else { return }
        // Clear any other code wrongly using this letter.
        for (k, v) in guesses where v == decoder[code] && k != code { guesses[k] = nil }
        guesses[code] = decoder[code]
        selectNextEmpty(after: code)
        checkSolved()
    }
}

/// Wraps words onto new lines like text.
struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? .infinity
        var x: CGFloat = 0, y: CGFloat = 0, rowHeight: CGFloat = 0, maxX: CGFloat = 0
        for view in subviews {
            let size = view.sizeThatFits(.unspecified)
            if x > 0 && x + size.width > width { x = 0; y += rowHeight + spacing; rowHeight = 0 }
            x += size.width + spacing
            maxX = max(maxX, x - spacing)
            rowHeight = max(rowHeight, size.height)
        }
        return CGSize(width: maxX, height: y + rowHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var x = bounds.minX, y = bounds.minY, rowHeight: CGFloat = 0
        for view in subviews {
            let size = view.sizeThatFits(.unspecified)
            if x > bounds.minX && x + size.width > bounds.maxX { x = bounds.minX; y += rowHeight + spacing; rowHeight = 0 }
            view.place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(size))
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
    }
}
