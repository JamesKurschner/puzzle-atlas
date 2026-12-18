import SwiftUI

/// On-screen A–Z keyboard so the board stays visible (no system keyboard popping up).
struct LetterKeyboard: View {
    let onLetter: (Character) -> Void
    let onDelete: () -> Void

    private let rows = ["QWERTYUIOP", "ASDFGHJKL", "ZXCVBNM"]

    var body: some View {
        VStack(spacing: 6) {
            ForEach(rows, id: \.self) { row in
                HStack(spacing: 5) {
                    ForEach(Array(row), id: \.self) { ch in
                        key(String(ch)) { onLetter(ch) }
                    }
                    if row == rows.last {
                        key(nil, systemImage: "delete.left", action: onDelete)
                            .frame(maxWidth: 52)
                    }
                }
            }
        }
        .sensoryFeedback(.selection, trigger: tapCount)
    }

    @State private var tapCount = 0

    private func key(_ title: String?, systemImage: String? = nil, action: @escaping () -> Void) -> some View {
        Button {
            tapCount += 1
            action()
        } label: {
            Group {
                if let title { Text(title) } else if let systemImage { Image(systemName: systemImage) }
            }
            .font(.system(size: 19, weight: .medium))
            .frame(maxWidth: .infinity, minHeight: 42)
            .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 6))
            .foregroundStyle(.primary)
        }
        .buttonStyle(.plain)
    }
}
