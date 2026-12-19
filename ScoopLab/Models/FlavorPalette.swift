import Foundation

struct ColorPair: Hashable, Codable, Sendable {
    let light: String
    let dark: String
}

struct FlavorPalette: Hashable, Codable, Sendable {
    let scoopBottom: ColorPair
    let scoopMiddle: ColorPair
    let scoopTop: ColorPair
    let drip: String
}
