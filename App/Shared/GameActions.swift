import SwiftUI

/// Actions a game view can trigger on the screen that hosts it.
struct GameActions {
    /// Call once when the puzzle is solved.
    var solved: () -> Void = {}
    /// Call with the hint to perform; the host spends a hint or offers a rewarded ad first.
    var useHint: (@escaping () -> Void) -> Void = { $0() }
}

private struct GameActionsKey: EnvironmentKey {
    static let defaultValue = GameActions()
}

extension EnvironmentValues {
    var gameActions: GameActions {
        get { self[GameActionsKey.self] }
        set { self[GameActionsKey.self] = newValue }
    }
}

/// Standard hint button used by every game.
struct HintButton: View {
    @Environment(\.gameActions) private var actions
    @Environment(ProgressStore.self) private var progress
    let perform: () -> Void

    var body: some View {
        Button {
            actions.useHint(perform)
        } label: {
            Label {
                Text("Hint")
            } icon: {
                Image(systemName: progress.hints > 0 ? "lightbulb" : "play.rectangle")
            }
            .overlay(alignment: .topTrailing) {
                if progress.hints > 0 {
                    Text("\(progress.hints)")
                        .font(.caption2.bold())
                        .padding(4)
                        .background(Circle().fill(.red))
                        .foregroundStyle(.white)
                        .offset(x: 10, y: -10)
                }
            }
        }
        .buttonStyle(.pill)
    }
}

/// Square board that fits the space it's given.
struct SquareBoard<Content: View>: View {
    let rows: Int
    let cols: Int
    var card = true
    @ViewBuilder let content: (CGFloat) -> Content

    var body: some View {
        if card {
            board.boardCard(padding: 8)
        } else {
            board
        }
    }

    private var board: some View {
        GeometryReader { geo in
            let cell = floor(min(geo.size.width / CGFloat(cols), geo.size.height / CGFloat(rows)))
            content(cell)
                .frame(width: cell * CGFloat(cols), height: cell * CGFloat(rows))
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .aspectRatio(CGFloat(cols) / CGFloat(rows), contentMode: .fit)
    }
}

extension Int {
    /// 75 -> "1:15"
    var clockString: String { String(format: "%d:%02d", self / 60, self % 60) }
}
