import SwiftUI
import PuzzleKit

extension Color {
    init(hex: UInt32) {
        self.init(red: Double((hex >> 16) & 0xFF) / 255, green: Double((hex >> 8) & 0xFF) / 255, blue: Double(hex & 0xFF) / 255)
    }
}

/// The look of one destination: sky, scenery and accent color. Everything is drawn in code,
/// so there is no art to buy or license.
struct DestinationTheme {
    enum Layer {
        case hills(Color, height: CGFloat)
        case mountains(Color, height: CGFloat, snow: Bool)
        case city(Color, height: CGFloat, lit: Bool)
        case tower(Color)             // lattice tower
        case castle(Color)
        case domes(Color, minarets: Bool)
        case pyramids(Color, stepped: Bool)
        case acacias(Color)
        case mesa(Color)
        case pagodas(Color)
        case sails(Color)
        case palms(Color)
        case icebergs(Color)
        case water(Color, height: CGFloat)
        case statue(Color)            // figure on a peak
    }

    let skyTop: Color
    let skyBottom: Color
    let accent: Color
    let night: Bool
    let aurora: Bool
    let layers: [Layer]

    static func forDestination(_ index: Int) -> DestinationTheme {
        all[min(max(index, 0), all.count - 1)]
    }

    static let all: [DestinationTheme] = [
        // 0 Lisbon: terracotta hills at golden hour
        .init(skyTop: Color(hex: 0xF7B267), skyBottom: Color(hex: 0xFCE7C8), accent: Color(hex: 0xC8553D), night: false, aurora: false,
              layers: [.hills(Color(hex: 0xE9A178), height: 0.30), .city(Color(hex: 0xC8553D), height: 0.22, lit: false), .water(Color(hex: 0x3D7EA6), height: 0.07)]),
        // 1 Paris: lavender dusk with the tower
        .init(skyTop: Color(hex: 0x7B6FB0), skyBottom: Color(hex: 0xF3C6D3), accent: Color(hex: 0x5B4B8A), night: false, aurora: false,
              layers: [.tower(Color(hex: 0x3E3566)), .city(Color(hex: 0x4E4380), height: 0.16, lit: true)]),
        // 2 Edinburgh: misty green hills and a castle
        .init(skyTop: Color(hex: 0x8FA3B0), skyBottom: Color(hex: 0xDDE5E8), accent: Color(hex: 0x3F6E57), night: false, aurora: false,
              layers: [.hills(Color(hex: 0x86A88F), height: 0.34), .castle(Color(hex: 0x4A5A55)), .hills(Color(hex: 0x3F6E57), height: 0.16)]),
        // 3 Reykjavík: northern lights over snowy peaks
        .init(skyTop: Color(hex: 0x0B1A33), skyBottom: Color(hex: 0x1D4E5F), accent: Color(hex: 0x3FD0B0), night: true, aurora: true,
              layers: [.mountains(Color(hex: 0x2B4257), height: 0.30, snow: true), .city(Color(hex: 0x15232F), height: 0.10, lit: true)]),
        // 4 Rome: golden domes
        .init(skyTop: Color(hex: 0xF4A259), skyBottom: Color(hex: 0xFBE3B5), accent: Color(hex: 0xB5651D), night: false, aurora: false,
              layers: [.hills(Color(hex: 0xD9A066), height: 0.24), .domes(Color(hex: 0x9C5A2E), minarets: false)]),
        // 5 Istanbul: domes and minarets at dusk
        .init(skyTop: Color(hex: 0x5D4A8C), skyBottom: Color(hex: 0xF6A06B), accent: Color(hex: 0xC2406B), night: false, aurora: false,
              layers: [.domes(Color(hex: 0x3B2D5C), minarets: true), .water(Color(hex: 0x2E4C7A), height: 0.09)]),
        // 6 Cairo: pyramids in the desert
        .init(skyTop: Color(hex: 0xF6C177), skyBottom: Color(hex: 0xFDEBC8), accent: Color(hex: 0xC08B3E), night: false, aurora: false,
              layers: [.pyramids(Color(hex: 0xD9A45B), stepped: false), .hills(Color(hex: 0xE8C27E), height: 0.10)]),
        // 7 Nairobi: savanna sunset with acacias
        .init(skyTop: Color(hex: 0xF28C38), skyBottom: Color(hex: 0xFCD581), accent: Color(hex: 0xB5541C), night: false, aurora: false,
              layers: [.hills(Color(hex: 0xC97B3A), height: 0.14), .acacias(Color(hex: 0x4A2C17))]),
        // 8 Cape Town: flat-topped mountain over the sea
        .init(skyTop: Color(hex: 0x4F9BD9), skyBottom: Color(hex: 0xCDE8F6), accent: Color(hex: 0x1F6F9F), night: false, aurora: false,
              layers: [.mesa(Color(hex: 0x5C6F7C)), .city(Color(hex: 0x8094A3), height: 0.08, lit: false), .water(Color(hex: 0x1F6F9F), height: 0.10)]),
        // 9 Mumbai: warm seaside skyline
        .init(skyTop: Color(hex: 0xF5875A), skyBottom: Color(hex: 0xFFD9A0), accent: Color(hex: 0xD1495B), night: false, aurora: false,
              layers: [.city(Color(hex: 0x8C3B4A), height: 0.24, lit: false), .water(Color(hex: 0x3A6EA5), height: 0.10)]),
        // 10 Bangkok: golden temple spires
        .init(skyTop: Color(hex: 0xF9C74F), skyBottom: Color(hex: 0xFFF1C1), accent: Color(hex: 0xC9862B), night: false, aurora: false,
              layers: [.pagodas(Color(hex: 0xB8741A)), .water(Color(hex: 0x6E8B3D), height: 0.07)]),
        // 11 Beijing: red pagodas and hills
        .init(skyTop: Color(hex: 0xE07A5F), skyBottom: Color(hex: 0xF9DCC4), accent: Color(hex: 0xB23A48), night: false, aurora: false,
              layers: [.hills(Color(hex: 0xC9897A), height: 0.28), .pagodas(Color(hex: 0x8E2C3A))]),
        // 12 Seoul: mountains around the city
        .init(skyTop: Color(hex: 0x86A8E7), skyBottom: Color(hex: 0xF6D7E8), accent: Color(hex: 0x5470C6), night: false, aurora: false,
              layers: [.mountains(Color(hex: 0x7C8FB8), height: 0.32, snow: false), .city(Color(hex: 0x4D5D8C), height: 0.18, lit: false)]),
        // 13 Kyoto: blossom pink with pagodas
        .init(skyTop: Color(hex: 0xF4A6C1), skyBottom: Color(hex: 0xFDE7EF), accent: Color(hex: 0xC2185B), night: false, aurora: false,
              layers: [.hills(Color(hex: 0xE59BB4), height: 0.26), .pagodas(Color(hex: 0x6D2E46))]),
        // 14 Sydney: harbor and sails
        .init(skyTop: Color(hex: 0x3FA7D6), skyBottom: Color(hex: 0xCFEFFF), accent: Color(hex: 0x0E7C9E), night: false, aurora: false,
              layers: [.city(Color(hex: 0x6C8CA3), height: 0.16, lit: false), .sails(Color.white), .water(Color(hex: 0x0E7C9E), height: 0.11)]),
        // 15 Queenstown: alpine lake
        .init(skyTop: Color(hex: 0x5AA9E6), skyBottom: Color(hex: 0xE3F2FD), accent: Color(hex: 0x2A7F62), night: false, aurora: false,
              layers: [.mountains(Color(hex: 0x5D7A8C), height: 0.36, snow: true), .hills(Color(hex: 0x2A7F62), height: 0.14), .water(Color(hex: 0x3B8EA5), height: 0.07)]),
        // 16 Honolulu: tropical palms
        .init(skyTop: Color(hex: 0x2EC4B6), skyBottom: Color(hex: 0xFFE8B0), accent: Color(hex: 0x0F9D8C), night: false, aurora: false,
              layers: [.mountains(Color(hex: 0x4E8D7C), height: 0.22, snow: false), .water(Color(hex: 0x1A8FB0), height: 0.10), .palms(Color(hex: 0x1D4D3F))]),
        // 17 Vancouver: forest and mountains
        .init(skyTop: Color(hex: 0x6CA6C1), skyBottom: Color(hex: 0xE0F0F5), accent: Color(hex: 0x2F6B4F), night: false, aurora: false,
              layers: [.mountains(Color(hex: 0x6E8B96), height: 0.34, snow: true), .city(Color(hex: 0x37525E), height: 0.17, lit: false), .water(Color(hex: 0x2F6B8F), height: 0.07)]),
        // 18 New York: night skyline
        .init(skyTop: Color(hex: 0x0D1B2A), skyBottom: Color(hex: 0x415A77), accent: Color(hex: 0xF4B942), night: true, aurora: false,
              layers: [.city(Color(hex: 0x1B263B), height: 0.38, lit: true), .water(Color(hex: 0x14213D), height: 0.06)]),
        // 19 Havana: pastel seafront
        .init(skyTop: Color(hex: 0x4CC9F0), skyBottom: Color(hex: 0xFFE5EC), accent: Color(hex: 0xF72585), night: false, aurora: false,
              layers: [.city(Color(hex: 0xF4A3B5), height: 0.15, lit: false), .palms(Color(hex: 0x2D6A4F)), .water(Color(hex: 0x219EBC), height: 0.08)]),
        // 20 Mexico City: step pyramid and volcanoes
        .init(skyTop: Color(hex: 0xF28F3B), skyBottom: Color(hex: 0xFFE3B3), accent: Color(hex: 0xC8553D), night: false, aurora: false,
              layers: [.mountains(Color(hex: 0xB0796A), height: 0.30, snow: true), .pyramids(Color(hex: 0x8C5A3C), stepped: true)]),
        // 21 Cusco: green Andes
        .init(skyTop: Color(hex: 0x74C69D), skyBottom: Color(hex: 0xE9F5DB), accent: Color(hex: 0x2D6A4F), night: false, aurora: false,
              layers: [.mountains(Color(hex: 0x52796F), height: 0.40, snow: false), .hills(Color(hex: 0x2D6A4F), height: 0.18)]),
        // 22 Rio: statue on the peak and the bay
        .init(skyTop: Color(hex: 0x48CAE4), skyBottom: Color(hex: 0xFFF3B0), accent: Color(hex: 0x009B3A), night: false, aurora: false,
              layers: [.statue(Color(hex: 0x2B5D3A)), .water(Color(hex: 0x0077B6), height: 0.10)]),
        // 23 Buenos Aires: twilight boulevards
        .init(skyTop: Color(hex: 0x6A8EAE), skyBottom: Color(hex: 0xF5E1C8), accent: Color(hex: 0x3D5A80), night: false, aurora: false,
              layers: [.city(Color(hex: 0x3D5A80), height: 0.22, lit: true), .water(Color(hex: 0x6E7F8D), height: 0.06)]),
        // 24 Antarctica: ice and penguin weather
        .init(skyTop: Color(hex: 0xA8DADC), skyBottom: Color(hex: 0xF1FAFF), accent: Color(hex: 0x457B9D), night: false, aurora: false,
              layers: [.mountains(Color(hex: 0xDDEFF7), height: 0.28, snow: true), .icebergs(Color.white), .water(Color(hex: 0x5B8FB9), height: 0.09)]),
    ]
}
