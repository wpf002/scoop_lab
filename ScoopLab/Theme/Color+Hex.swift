import SwiftUI

struct RGBComponents: Equatable {
    let red: Double
    let green: Double
    let blue: Double

    static let fallbackGray = RGBComponents(red: 0.5, green: 0.5, blue: 0.5)

    /// Parses "#e8c97a" or "e8c97a". Returns nil on malformed input so callers
    /// can fall back instead of crashing on AI-generated palettes.
    init?(hex: String) {
        let cleaned = hex.trimmingCharacters(in: .whitespaces)
            .replacingOccurrences(of: "#", with: "")
        guard cleaned.count == 6, cleaned.allSatisfy(\.isHexDigit),
              let value = UInt32(cleaned, radix: 16) else { return nil }
        red = Double((value >> 16) & 0xFF) / 255.0
        green = Double((value >> 8) & 0xFF) / 255.0
        blue = Double(value & 0xFF) / 255.0
    }

    init(red: Double, green: Double, blue: Double) {
        self.red = red
        self.green = green
        self.blue = blue
    }
}

extension Color {
    init(hex: String) {
        let rgb = RGBComponents(hex: hex) ?? .fallbackGray
        self = Color(red: rgb.red, green: rgb.green, blue: rgb.blue)
    }
}

extension ColorPair {
    var lightColor: Color { Color(hex: light) }
    var darkColor: Color { Color(hex: dark) }
}
