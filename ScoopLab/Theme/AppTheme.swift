import SwiftUI

enum AppTheme {
    /// Typography. PostScript names of the named instances inside the bundled
    /// variable fonts; `relativeTo` keeps every size on Dynamic Type.
    static func display(
        size: CGFloat,
        weight: Font.Weight = .semibold,
        relativeTo style: Font.TextStyle = .title
    ) -> Font {
        .custom(FontName.fraunces(weight), size: size, relativeTo: style)
    }

    static func body(
        size: CGFloat,
        weight: Font.Weight = .regular,
        relativeTo style: Font.TextStyle = .body
    ) -> Font {
        .custom(FontName.dmSans(weight), size: size, relativeTo: style)
    }

    enum FontName {
        static func fraunces(_ weight: Font.Weight) -> String {
            switch weight {
            case .ultraLight, .thin: "Fraunces-Thin"
            case .light: "Fraunces-Light"
            case .semibold: "Fraunces-SemiBold"
            case .bold, .heavy, .black: "Fraunces-Bold"
            default: "Fraunces-Regular"
            }
        }

        /// DM Sans ships as one variable font; CoreText registers its named
        /// weight instances under the default 9pt optical-size name.
        static func dmSans(_ weight: Font.Weight) -> String {
            let instance = switch weight {
            case .ultraLight, .thin: "Thin"
            case .light: "Light"
            case .medium: "Medium"
            case .semibold: "SemiBold"
            case .bold: "Bold"
            case .heavy, .black: "Black"
            default: "Regular"
            }
            return "DMSans-9ptRegular_\(instance)"
        }

        static let allBundled: [String] = [
            "Fraunces-Thin", "Fraunces-Light", "Fraunces-Regular", "Fraunces-SemiBold",
            "Fraunces-Bold"
        ] + ["Thin", "Light", "Regular", "Medium", "SemiBold", "Bold", "Black"]
            .map { "DMSans-9ptRegular_\($0)" }
    }

    // Spacing
    static let spacing1: CGFloat = 4
    static let spacing2: CGFloat = 8
    static let spacing3: CGFloat = 12
    static let spacing4: CGFloat = 16
    static let spacing5: CGFloat = 24
    static let spacing6: CGFloat = 32
    static let spacing7: CGFloat = 48

    // Radii
    static let radiusS: CGFloat = 8
    static let radiusM: CGFloat = 16
    static let radiusL: CGFloat = 24

    static let minimumTouchTarget: CGFloat = 44

    // Cone palette
    static let coneTop = Color(hex: "#e8c181")
    static let coneBottom = Color(hex: "#a06832")
    static let coneStroke = Color(hex: "#6b3e15")

    // Semantic surfaces, warm-tinted to match the waffle-cone accent.
    static let cardSurface = Color("CardSurface")
    static let pageBackground = Color("PageBackground")
    static let labTint = Color("LabTint")

    /// Muted palette for empty states.
    static let emptyPalette = FlavorPalette(
        scoopBottom: ColorPair(light: "#ece3d6", dark: "#c9bba8"),
        scoopMiddle: ColorPair(light: "#f1e9de", dark: "#d3c6b4"),
        scoopTop: ColorPair(light: "#f6efe6", dark: "#ddd2c2"),
        drip: "#d3c6b4"
    )
}
