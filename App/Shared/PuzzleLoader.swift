import SwiftUI
import PuzzleKit

/// Generates a puzzle off the main thread, then shows the game content.
struct PuzzleLoader<Puzzle: Sendable, Content: View>: View {
    let request: PuzzleRequest
    let generate: @Sendable (UInt64, Difficulty) -> Puzzle
    @ViewBuilder let content: (Puzzle) -> Content
    @State private var puzzle: Puzzle?

    var body: some View {
        Group {
            if let puzzle {
                content(puzzle)
            } else {
                ProgressView("Building puzzle…").frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .task {
            let seed = request.seed, difficulty = request.difficulty, make = generate
            puzzle = await Task.detached(priority: .userInitiated) { make(seed, difficulty) }.value
        }
    }
}
