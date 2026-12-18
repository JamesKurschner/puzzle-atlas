import Foundation

/// A stop on the world tour. Facts are short, well-known and written for this app.
public struct Destination: Identifiable, Hashable, Sendable {
    public var id: Int { index }
    public let index: Int
    public let city: String
    public let country: String
    public let flag: String     // emoji, free to use, no art needed
    public let fact: String
    /// Stamps needed to travel here from the previous stop (0 for the first).
    public let cost: Int
}

public enum Atlas {
    /// Stamps for finishing a puzzle.
    public static let stampsPerLevel = 1
    public static let stampsPerDaily = 2

    private static let raw: [(String, String, String, String)] = [
        ("Lisbon", "Portugal", "🇵🇹", "Lisbon's yellow trams have rattled up its steep hills for more than a century."),
        ("Paris", "France", "🇫🇷", "The Eiffel Tower was built for the 1889 World's Fair and was meant to be temporary."),
        ("Edinburgh", "Scotland", "🏴󠁧󠁢󠁳󠁣󠁴󠁿", "Edinburgh Castle sits on Castle Rock, the plug of an ancient volcano."),
        ("Reykjavík", "Iceland", "🇮🇸", "Reykjavík is the northernmost capital city of any country."),
        ("Rome", "Italy", "🇮🇹", "Coins tossed into the Trevi Fountain are collected and given to charity."),
        ("Istanbul", "Türkiye", "🇹🇷", "Istanbul spans two continents, with Europe and Asia split by the Bosphorus."),
        ("Cairo", "Egypt", "🇪🇬", "The Great Pyramid of Giza was the tallest human-made structure for thousands of years."),
        ("Nairobi", "Kenya", "🇰🇪", "Nairobi has a national park, with lions and giraffes, inside the city limits."),
        ("Cape Town", "South Africa", "🇿🇦", "The cloud that often spills over Table Mountain is nicknamed the tablecloth."),
        ("Mumbai", "India", "🇮🇳", "Mumbai's dabbawalas deliver around 200,000 home-cooked lunches every working day."),
        ("Bangkok", "Thailand", "🇹🇭", "Bangkok's full ceremonial name is one of the longest place names in the world."),
        ("Beijing", "China", "🇨🇳", "The Forbidden City was home to Chinese emperors for about 500 years."),
        ("Seoul", "South Korea", "🇰🇷", "Seoul has been the capital of Korea for more than 600 years."),
        ("Kyoto", "Japan", "🇯🇵", "Kyoto is home to well over a thousand Buddhist temples."),
        ("Sydney", "Australia", "🇦🇺", "The Sydney Opera House roof is covered by more than a million tiles."),
        ("Queenstown", "New Zealand", "🇳🇿", "Queenstown is known as the home of commercial bungee jumping."),
        ("Honolulu", "Hawaii, USA", "🌺", "Hawaii's state fish is the humuhumunukunukuāpuaʻa, a reef triggerfish."),
        ("Vancouver", "Canada", "🇨🇦", "Vancouver's Stanley Park is bigger than New York's Central Park."),
        ("New York", "USA", "🇺🇸", "The Statue of Liberty was a gift from France, dedicated in 1886."),
        ("Havana", "Cuba", "🇨🇺", "Havana is famous for colorful classic cars from the 1950s still on its streets."),
        ("Mexico City", "Mexico", "🇲🇽", "Mexico City stands where the Aztec capital Tenochtitlan was built on a lake."),
        ("Cusco", "Peru", "🇵🇪", "Cusco was the capital of the Inca Empire and is the gateway to Machu Picchu."),
        ("Rio de Janeiro", "Brazil", "🇧🇷", "The Christ the Redeemer statue looks over Rio from Corcovado mountain."),
        ("Buenos Aires", "Argentina", "🇦🇷", "Buenos Aires is one of the birthplaces of the tango."),
        ("Antarctica", "The South Pole", "🐧", "Antarctica's ice holds most of the fresh water on Earth."),
    ]

    public static let route: [Destination] = raw.enumerated().map { i, d in
        Destination(index: i, city: d.0, country: d.1, flag: d.2, fact: d.3, cost: i == 0 ? 0 : 3 + i)
    }

    /// Total stamps needed to arrive at each destination.
    public static let thresholds: [Int] = {
        var total = 0
        return route.map { total += $0.cost; return total }
    }()

    public struct Position: Equatable, Sendable {
        public let current: Destination
        public let next: Destination?
        /// Stamps collected since arriving at `current`.
        public let progress: Int
        /// Stamps needed for the next leg (nil once the tour is complete).
        public let legCost: Int?

        public var fraction: Double {
            guard let legCost, legCost > 0 else { return 1 }
            return min(1, Double(progress) / Double(legCost))
        }
    }

    public static func position(stamps: Int) -> Position {
        let index = thresholds.lastIndex { $0 <= stamps } ?? 0
        let next = index + 1 < route.count ? route[index + 1] : nil
        return Position(current: route[index], next: next,
                        progress: stamps - thresholds[index], legCost: next?.cost)
    }
}
