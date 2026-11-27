import Foundation
import UIKit

nonisolated struct Hero: Codable {
    let id: Int
    let name: String
    let powerstats: Powerstats?
    let appearance: Appearance?
    let biography: Biography?
    let work: Work?
    let images: HeroImages?
}

nonisolated struct Powerstats: Codable {
    let intelligence: Int?
    let strength: Int?
    let speed: Int?
    let durability: Int?
    let power: Int?
    let combat: Int?
}

nonisolated struct Appearance: Codable {
    let gender: String?
    let race: String?
    let height: [String]?
    let weight: [String]?
    let eyeColor: String?
    let hairColor: String?
}

nonisolated struct Biography: Codable {
    let fullName: String?
    let placeOfBirth: String?
    let publisher: String?
    let alignment: String?
}

nonisolated struct Work: Codable {
    let occupation: String?
}

nonisolated struct HeroImages: Codable {
    let xs: String?
    let sm: String?
    let md: String?
    let lg: String?
}

nonisolated enum Gender {
    case male, female, unknown

    init(apiValue: String?) {
        switch apiValue?.lowercased() {
        case "male": self = .male
        case "female": self = .female
        default: self = .unknown
        }
    }
}

nonisolated enum HeroAlignment {
    case good, bad, neutral, unknown

    init(apiValue: String?) {
        switch apiValue?.lowercased() {
        case "good": self = .good
        case "bad": self = .bad
        case "neutral": self = .neutral
        default: self = .unknown
        }
    }
}

nonisolated enum UnitSystem {
    case metric, imperial
}

nonisolated struct PowerStat {
    let name: String
    let value: Int?
}

extension String {
    var meaningful: String? {
        let trimmed = trimmingCharacters(in: .whitespacesAndNewlines)
        let placeholders: Set<String> = [
            "", "-", "null", "none", "n/a", "unknown",
        ]
        return placeholders.contains(trimmed.lowercased()) ? nil : trimmed
    }
}

extension Hero {
    static let unknownText = "Unknown"

    var gender: Gender { Gender(apiValue: appearance?.gender) }
    var alignment: HeroAlignment {
        HeroAlignment(apiValue: biography?.alignment)
    }

    var fullName: String { Hero.display(biography?.fullName) }
    var publisher: String { Hero.display(biography?.publisher) }
    var placeOfBirth: String { Hero.display(biography?.placeOfBirth) }
    var occupation: String { Hero.display(work?.occupation) }
    var race: String { Hero.display(appearance?.race) }
    var eyeColor: String { Hero.display(appearance?.eyeColor) }
    var hairColor: String { Hero.display(appearance?.hairColor) }

    func height(in units: UnitSystem) -> String {
        Hero.measurement(appearance?.height, units: units)
    }

    func weight(in units: UnitSystem) -> String {
        Hero.measurement(appearance?.weight, units: units)
    }

    var stats: [PowerStat] {
        let p = powerstats
        return [
            PowerStat(name: "Intelligence", value: p?.intelligence),
            PowerStat(name: "Strength", value: p?.strength),
            PowerStat(name: "Speed", value: p?.speed),
            PowerStat(name: "Durability", value: p?.durability),
            PowerStat(name: "Power", value: p?.power),
            PowerStat(name: "Combat", value: p?.combat),
        ]
    }

    var imageURL: URL? {
        guard let link = images?.lg ?? images?.md else { return nil }
        return URL(string: link)
    }

    private static func display(_ value: String?) -> String {
        value?.meaningful ?? unknownText
    }

    private static func measurement(_ values: [String]?, units: UnitSystem)
        -> String
    {
        let index = units == .imperial ? 0 : 1
        guard let values, values.indices.contains(index),
            let text = values[index].meaningful,
            text.contains(where: { $0.isNumber && $0 != "0" })
        else {
            return unknownText
        }
        return text
    }
}

extension Gender {
    var symbolName: String {
        switch self {
        case .male: "figure.stand"
        case .female: "figure.stand.dress"
        case .unknown: "questionmark"
        }
    }

    var color: UIColor {
        switch self {
        case .male: .systemBlue
        case .female: .systemPink
        case .unknown: .systemGray
        }
    }

    var accessibilityName: String {
        switch self {
        case .male: "Male"
        case .female: "Female"
        case .unknown: "Gender unknown"
        }
    }
}

extension HeroAlignment {
    var title: String {
        switch self {
        case .good: "Hero"
        case .bad: "Villain"
        case .neutral: "Neutral"
        case .unknown: "Alignment unknown"
        }
    }

    var symbolName: String {
        switch self {
        case .good: "shield.fill"
        case .bad: "flame.fill"
        case .neutral: "circle.lefthalf.filled"
        case .unknown: "questionmark.circle"
        }
    }

    var color: UIColor {
        switch self {
        case .good: .systemGreen
        case .bad: .systemRed
        case .neutral: .systemOrange
        case .unknown: .systemGray
        }
    }
}
