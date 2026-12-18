import SwiftUI
import PuzzleKit

/// Where the player is right now, so every screen can dress up for that place.
struct Place {
    let destination: Destination
    var theme: DestinationTheme { DestinationTheme.forDestination(destination.index) }
}

private struct PlaceKey: EnvironmentKey {
    static let defaultValue = Place(destination: Atlas.route[0])
}

extension EnvironmentValues {
    var place: Place {
        get { self[PlaceKey.self] }
        set { self[PlaceKey.self] = newValue }
    }
}

// MARK: - Surfaces

/// Frosted card that holds a game board above the scenery.
struct BoardCard: ViewModifier {
    var padding: CGFloat = 10
    func body(content: Content) -> some View {
        content
            .padding(padding)
            .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 24, style: .continuous).strokeBorder(.white.opacity(0.35), lineWidth: 1))
            .shadow(color: .black.opacity(0.18), radius: 14, y: 6)
    }
}

/// Frosted bar for a game's status line and buttons.
struct ControlBar: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.subheadline.weight(.semibold))
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(.regularMaterial, in: Capsule())
            .shadow(color: .black.opacity(0.12), radius: 8, y: 3)
    }
}

/// Small frosted chip for instructions that sit on the scenery.
struct CaptionChip: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.caption.weight(.medium))
            .foregroundStyle(.secondary)
            .multilineTextAlignment(.center)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(.thinMaterial, in: Capsule())
    }
}

extension View {
    func boardCard(padding: CGFloat = 10) -> some View { modifier(BoardCard(padding: padding)) }
    func controlBar() -> some View { modifier(ControlBar()) }
    func captionChip() -> some View { modifier(CaptionChip()) }
    /// Section title that stays readable on any scenery.
    func sectionChip() -> some View {
        padding(.horizontal, 12).padding(.vertical, 5).background(.regularMaterial, in: Capsule())
    }
}

// MARK: - Buttons

/// Rounded, slightly raised button used across games.
struct PillButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled
    var prominent = false

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.subheadline.weight(.semibold))
            .labelStyle(.titleAndIcon)
            .padding(.horizontal, 12)
            .padding(.vertical, 7)
            .foregroundStyle(prominent ? AnyShapeStyle(.white) : AnyShapeStyle(.primary))
            .background {
                if prominent {
                    Capsule().fill(.tint)
                } else {
                    Capsule().fill(.background.opacity(0.85))
                }
            }
            .overlay(Capsule().strokeBorder(.tint.opacity(prominent ? 0 : 0.5), lineWidth: 1.5))
            .scaleEffect(configuration.isPressed ? 0.94 : 1)
            .opacity(isEnabled ? 1 : 0.45)
            .animation(.spring(duration: 0.2), value: configuration.isPressed)
    }
}

extension ButtonStyle where Self == PillButtonStyle {
    static var pill: PillButtonStyle { PillButtonStyle() }
    static var pillProminent: PillButtonStyle { PillButtonStyle(prominent: true) }
}

/// Big tactile key for number pads and letter tiles.
struct KeyButtonStyle: ButtonStyle {
    var fill: Color? = nil
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .background {
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(fill.map { AnyShapeStyle($0.gradient) } ?? AnyShapeStyle(.background))
                    .shadow(color: .black.opacity(configuration.isPressed ? 0.05 : 0.18), radius: configuration.isPressed ? 1 : 2, y: configuration.isPressed ? 0 : 2)
            }
            .scaleEffect(configuration.isPressed ? 0.95 : 1)
            .animation(.spring(duration: 0.15), value: configuration.isPressed)
    }
}

extension ButtonStyle where Self == KeyButtonStyle {
    static var key: KeyButtonStyle { KeyButtonStyle() }
    static func key(_ fill: Color) -> KeyButtonStyle { KeyButtonStyle(fill: fill) }
}
