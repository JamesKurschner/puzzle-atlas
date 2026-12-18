import SwiftUI
import PuzzleKit

/// A round passport stamp showing the game's symbol. Pure SwiftUI, no image assets.
struct StampView: View {
    let game: GameInfo
    var size: CGFloat = 44
    /// Varies the tilt so a page of stamps looks hand-pressed.
    var seed: Int = 0

    var body: some View {
        ZStack {
            Circle()
                .strokeBorder(game.tint, style: StrokeStyle(lineWidth: size * 0.05, dash: [size * 0.08, size * 0.05]))
            Circle()
                .strokeBorder(game.tint.opacity(0.8), lineWidth: size * 0.03)
                .padding(size * 0.1)
            Image(systemName: game.symbol)
                .font(.system(size: size * 0.36, weight: .bold))
                .foregroundStyle(game.tint)
        }
        .frame(width: size, height: size)
        .rotationEffect(.degrees(Double((seed &* 37) % 31) - 15))
        .opacity(0.9)
        .accessibilityLabel("\(game.title) stamp")
    }
}

/// Progress bar toward the next destination.
struct JourneyProgress: View {
    let position: Atlas.Position
    var compact = false

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            if let next = position.next, let cost = position.legCost {
                HStack {
                    Text("\(position.current.flag) \(position.current.city)")
                    Spacer()
                    Text("\(next.flag) \(next.city)")
                }
                .font(compact ? .caption.weight(.semibold) : .subheadline.weight(.semibold))
                ProgressView(value: position.fraction)
                    .tint(Theme.ink)
                Text("\(min(position.progress, cost)) of \(cost) stamps to \(next.city)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            } else {
                Text("World tour complete! \(position.current.flag)")
                    .font(.subheadline.weight(.semibold))
            }
        }
    }
}
