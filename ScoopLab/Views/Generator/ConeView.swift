import SwiftUI

struct ConeView: View {
    let palette: FlavorPalette
    let isPressed: Bool

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        GeometryReader { geo in
            let scale = geo.size.width / 120.0
            ZStack {
                cone(scale: scale)
                scoop(
                    center: CGPoint(x: 60, y: 78),
                    radius: 22,
                    pair: palette.scoopBottom,
                    scale: scale
                )
                scoop(
                    center: CGPoint(x: 60, y: 50),
                    radius: 18,
                    pair: palette.scoopMiddle,
                    scale: scale
                )
                scoop(
                    center: CGPoint(x: 60, y: 26),
                    radius: 14,
                    pair: palette.scoopTop,
                    scale: scale
                )
                cherry(scale: scale)
                drips(scale: scale)
            }
            .frame(width: geo.size.width, height: geo.size.height)
            .scaleEffect(isPressed ? 0.94 : 1.0)
            .animation(
                reduceMotion ? nil : .spring(response: 0.28, dampingFraction: 0.55),
                value: isPressed
            )
        }
        .aspectRatio(120.0 / 200.0, contentMode: .fit)
        .accessibilityHidden(true)
    }

    private func cone(scale: CGFloat) -> some View {
        ZStack {
            Path { p in
                p.move(to: CGPoint(x: 36 * scale, y: 96 * scale))
                p.addLine(to: CGPoint(x: 60 * scale, y: 190 * scale))
                p.addLine(to: CGPoint(x: 84 * scale, y: 96 * scale))
                p.closeSubpath()
            }
            .fill(LinearGradient(
                colors: [AppTheme.coneTop, AppTheme.coneBottom],
                startPoint: .top,
                endPoint: .bottom
            ))
            Path { p in
                p.move(to: CGPoint(x: 36 * scale, y: 96 * scale))
                p.addLine(to: CGPoint(x: 60 * scale, y: 190 * scale))
                p.addLine(to: CGPoint(x: 84 * scale, y: 96 * scale))
            }
            .stroke(AppTheme.coneStroke, lineWidth: 2 * scale)
            ZStack {
                ForEach(Array(waffleLines.enumerated()), id: \.offset) { _, line in
                    Path { p in
                        p.move(to: CGPoint(x: line.x1 * scale, y: line.y * scale))
                        p.addLine(to: CGPoint(x: line.x2 * scale, y: line.y * scale))
                    }
                    .stroke(AppTheme.coneStroke.opacity(0.4), lineWidth: 1.2 * scale)
                }
            }
            .mask {
                Path { p in
                    p.move(to: CGPoint(x: 36 * scale, y: 96 * scale))
                    p.addLine(to: CGPoint(x: 60 * scale, y: 190 * scale))
                    p.addLine(to: CGPoint(x: 84 * scale, y: 96 * scale))
                    p.closeSubpath()
                }
            }
        }
    }

    private struct WaffleLine { let x1: CGFloat; let x2: CGFloat; let y: CGFloat }
    private var waffleLines: [WaffleLine] {
        [
            .init(x1: 38, x2: 82, y: 106),
            .init(x1: 40, x2: 80, y: 118),
            .init(x1: 43, x2: 77, y: 130),
            .init(x1: 47, x2: 73, y: 143),
            .init(x1: 52, x2: 68, y: 158)
        ]
    }

    private func scoop(
        center: CGPoint,
        radius: CGFloat,
        pair: ColorPair,
        scale: CGFloat
    ) -> some View {
        let c = CGPoint(x: center.x * scale, y: center.y * scale)
        let r = radius * scale
        return ZStack {
            Circle().fill(RadialGradient(
                colors: [pair.lightColor, pair.darkColor],
                center: UnitPoint(x: 0.45, y: 0.38),
                startRadius: 0, endRadius: r
            ))
            Circle().stroke(pair.darkColor.opacity(0.85), lineWidth: 1.8 * scale)
        }
        .frame(width: r * 2, height: r * 2)
        .position(c)
    }

    private func cherry(scale: CGFloat) -> some View {
        let c = CGPoint(x: 60 * scale, y: 9 * scale)
        let r = 5.5 * scale
        let fill = Color(hex: "#c8203c")
        let stroke = Color(hex: "#7a0a1a")
        return ZStack {
            Circle().fill(fill).frame(width: r * 2, height: r * 2).position(c)
            Circle().stroke(stroke, lineWidth: 1.2 * scale).frame(width: r * 2, height: r * 2)
                .position(c)
            Path { p in
                p.move(to: CGPoint(x: 60 * scale, y: 9 * scale))
                p.addQuadCurve(
                    to: CGPoint(x: 70 * scale, y: 7 * scale),
                    control: CGPoint(x: 66 * scale, y: 4 * scale)
                )
            }
            .stroke(stroke, style: StrokeStyle(lineWidth: 1.5 * scale, lineCap: .round))
        }
    }

    private func drips(scale: CGFloat) -> some View {
        ZStack {
            Path { p in
                p.move(to: CGPoint(x: 50 * scale, y: 68 * scale))
                p.addQuadCurve(
                    to: CGPoint(x: 50 * scale, y: 82 * scale),
                    control: CGPoint(x: 48 * scale, y: 76 * scale)
                )
            }
            .stroke(
                Color(hex: palette.drip),
                style: StrokeStyle(lineWidth: 2.5 * scale, lineCap: .round)
            )
            Path { p in
                p.move(to: CGPoint(x: 71 * scale, y: 62 * scale))
                p.addQuadCurve(
                    to: CGPoint(x: 72 * scale, y: 78 * scale),
                    control: CGPoint(x: 74 * scale, y: 70 * scale)
                )
            }
            .stroke(
                Color(hex: palette.drip),
                style: StrokeStyle(lineWidth: 2 * scale, lineCap: .round)
            )
        }
    }
}
