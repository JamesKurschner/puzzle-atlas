import SwiftUI
import PuzzleKit

struct ScrambleGameView: View {
    let request: PuzzleRequest
    var body: some View {
        PuzzleLoader(request: request, generate: { ScrambleGenerator.generate(seed: $0, difficulty: $1) }) {
            ScramblePlay(round: $0)
        }
    }
}

private struct ScramblePlay: View {
    let round: ScrambleRound
    @Environment(\.gameActions) private var actions
    @Environment(\.place) private var place
    @State private var index = 0
    @State private var picked: [Int] = []       // indices into the scrambled letters
    @State private var lockedPrefix = 0          // letters revealed by hints
    @State private var showClue = false
    @State private var shake = 0

    private var item: ScrambleRound.Item { round.items[index] }
    private var guess: String { picked.map { item.letters[$0] }.joined() }

    var body: some View {
        VStack(spacing: 22) {
            HStack {
                Text("Word \(index + 1) of \(round.items.count)").foregroundStyle(.secondary)
                Spacer()
                HintButton { revealNext() }
            }
            .controlBar()
            Button(showClue ? item.clue : "Show clue (free)") { showClue = true }
                .font(.callout)
                .buttonStyle(.pill)

            // Answer slots
            HStack(spacing: 6) {
                ForEach(0..<item.answer.count, id: \.self) { k in
                    let ch = k < picked.count ? item.letters[picked[k]] : ""
                    Text(ch)
                        .font(.title.bold())
                        .frame(width: 38, height: 46)
                        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
                        .overlay(RoundedRectangle(cornerRadius: 10, style: .continuous).strokeBorder(k < lockedPrefix ? place.theme.accent : Color.primary.opacity(0.25), lineWidth: 2))
                }
            }
            .keyframeAnimator(initialValue: CGFloat(0), trigger: shake) { content, x in
                content.offset(x: x)
            } keyframes: { _ in
                KeyframeTrack {
                    CubicKeyframe(12, duration: 0.06)
                    CubicKeyframe(-12, duration: 0.08)
                    CubicKeyframe(8, duration: 0.08)
                    CubicKeyframe(0, duration: 0.06)
                }
            }
            // Letter tiles
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: min(item.letters.count, 5)), spacing: 8) {
                ForEach(0..<item.letters.count, id: \.self) { k in
                    let used = picked.contains(k)
                    Button { pick(k) } label: {
                        Text(item.letters[k])
                            .font(.title2.bold())
                            .frame(maxWidth: .infinity, minHeight: 52)
                            .foregroundStyle(used ? Color.secondary : Color.white)
                    }
                    .buttonStyle(.key(used ? Color.gray.opacity(0.25) : place.theme.accent))
                    .disabled(used)
                }
            }
            HStack {
                Button("Undo", systemImage: "delete.left") {
                    if picked.count > lockedPrefix { picked.removeLast() }
                }
                Button("Clear", systemImage: "xmark") { picked = Array(picked.prefix(lockedPrefix)) }
            }
            .buttonStyle(.pill)
            Spacer(minLength: 0)
        }
        .padding(.top, 8)
    }

    private func pick(_ k: Int) {
        picked.append(k)
        checkComplete()
    }

    private func checkComplete() {
        guard picked.count == item.answer.count else { return }
        if guess == item.answer {
            if index + 1 == round.items.count {
                actions.solved()
            } else {
                Task {
                    try? await Task.sleep(for: .milliseconds(400))
                    index += 1
                    picked = []; lockedPrefix = 0; showClue = false
                }
            }
        } else {
            shake += 1
            picked = Array(picked.prefix(lockedPrefix))
        }
    }

    /// Hint: lock in the next correct letter.
    private func revealNext() {
        guard lockedPrefix < item.answer.count else { return }
        picked = Array(picked.prefix(lockedPrefix))
        let target = Array(item.answer)[lockedPrefix]
        if let k = item.letters.indices.first(where: { item.letters[$0] == String(target) && !picked.contains($0) }) {
            picked.append(k)
            lockedPrefix += 1
            checkComplete()
        }
    }
}
