import SwiftUI
import PuzzleKit

/// Every destination on the tour, with the stamps collected there.
struct PassportView: View {
    @Environment(ProgressStore.self) private var progress
    @State private var postcard: Destination?

    var body: some View {
        let position = progress.position
        ScrollView {
            VStack(spacing: 14) {
                JourneyProgress(position: position)
                    .padding()
                    .background(Theme.card, in: RoundedRectangle(cornerRadius: 18))
                ForEach(Atlas.route) { dest in
                    let unlocked = dest.index <= position.current.index
                    PassportPage(destination: dest, unlocked: unlocked,
                                 isCurrent: dest.index == position.current.index,
                                 stamps: unlocked ? progress.stamps(at: dest.index) : [],
                                 stampsAway: Atlas.thresholds[dest.index] - progress.stampTotal)
                        .onTapGesture { if unlocked { postcard = dest } }
                }
            }
            .padding()
        }
        .background(Theme.paper)
        .navigationTitle("Passport")
        .sheet(item: $postcard) { PostcardView(destination: $0).presentationDetents([.medium]) }
    }
}

private struct PassportPage: View {
    let destination: Destination
    let unlocked: Bool
    let isCurrent: Bool
    let stamps: [ProgressStore.Stamp]
    let stampsAway: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            if unlocked {
                DestinationBackdrop(destination: destination.index, sceneryScale: 1.6)
                    .frame(height: 90)
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
            HStack {
                Text(unlocked ? destination.flag : "🔒").font(.largeTitle)
                VStack(alignment: .leading) {
                    Text(destination.city).font(.headline)
                    Text(unlocked ? destination.country : "\(stampsAway) stamps away")
                        .font(.caption).foregroundStyle(.secondary)
                }
                Spacer()
                if isCurrent {
                    Text("YOU ARE HERE").font(.caption2.bold())
                        .padding(.horizontal, 8).padding(.vertical, 4)
                        .background(Theme.ink, in: Capsule())
                        .foregroundStyle(.white)
                }
            }
            if unlocked && !stamps.isEmpty {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 40), spacing: 6)], spacing: 6) {
                    ForEach(Array(stamps.prefix(40).enumerated()), id: \.offset) { i, stamp in
                        if let game = GameCatalog.game(stamp.gameID) {
                            StampView(game: game, size: 40, seed: i + destination.index * 7)
                        }
                    }
                }
                if stamps.count > 40 {
                    Text("+\(stamps.count - 40) more").font(.caption).foregroundStyle(.secondary)
                }
            }
        }
        .padding()
        .background(Theme.card, in: RoundedRectangle(cornerRadius: 18))
        .opacity(unlocked ? 1 : 0.55)
    }
}

struct PostcardView: View {
    let destination: Destination

    var body: some View {
        VStack(spacing: 16) {
            DestinationBackdrop(destination: destination.index, sceneryScale: 1.4)
                .frame(height: 170)
                .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                .overlay(alignment: .bottomLeading) {
                    Text(destination.flag).font(.system(size: 56)).padding(10)
                }
            Text("Greetings from \(destination.city)!").font(.title2.bold())
            Text(destination.country).foregroundStyle(.secondary)
            Text(destination.fact)
                .multilineTextAlignment(.center)
                .padding()
                .background(Theme.paper, in: RoundedRectangle(cornerRadius: 14))
        }
        .padding()
    }
}
