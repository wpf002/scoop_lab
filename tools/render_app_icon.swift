// Renders the app icon and launch logo from the same geometry ConeView uses
// (a 120 x 200 design grid).
//
// Run from repo root:
//     swift tools/render_app_icon.swift

import AppKit

struct RGB {
    let hex: UInt32
    var cg: CGColor {
        CGColor(
            srgbRed: CGFloat((hex >> 16) & 0xFF) / 255,
            green: CGFloat((hex >> 8) & 0xFF) / 255,
            blue: CGFloat(hex & 0xFF) / 255,
            alpha: 1
        )
    }
}

struct Scoop {
    let center: CGPoint
    let radius: CGFloat
    let light: RGB
    let dark: RGB
}

let scoops = [
    Scoop(center: CGPoint(x: 60, y: 78), radius: 22, light: RGB(hex: 0xC6D99A), dark: RGB(hex: 0x6F8C42)),
    Scoop(center: CGPoint(x: 60, y: 50), radius: 18, light: RGB(hex: 0xF6C3BE), dark: RGB(hex: 0xC2665F)),
    Scoop(center: CGPoint(x: 60, y: 26), radius: 14, light: RGB(hex: 0xFAD88A), dark: RGB(hex: 0xD48F25))
]
let coneTop = RGB(hex: 0xE8C181)
let coneBottom = RGB(hex: 0xA06832)
let coneStroke = RGB(hex: 0x6B3E15)
let drip = RGB(hex: 0xC2665F)
let background = RGB(hex: 0xF6EBDD)

func drawCone(in ctx: CGContext, origin: CGPoint, scale: CGFloat) {
    // Design grid is y-down; flip into CoreGraphics' y-up space.
    func p(_ x: CGFloat, _ y: CGFloat) -> CGPoint {
        CGPoint(x: origin.x + x * scale, y: origin.y + (200 - y) * scale)
    }

    let cone = CGMutablePath()
    cone.move(to: p(36, 96))
    cone.addLine(to: p(60, 190))
    cone.addLine(to: p(84, 96))
    cone.closeSubpath()
    ctx.saveGState()
    ctx.addPath(cone)
    ctx.clip()
    let gradient = CGGradient(
        colorsSpace: CGColorSpace(name: CGColorSpace.sRGB),
        colors: [coneTop.cg, coneBottom.cg] as CFArray,
        locations: [0, 1]
    )!
    ctx.drawLinearGradient(gradient, start: p(60, 96), end: p(60, 190), options: [])
    ctx.setStrokeColor(coneStroke.cg.copy(alpha: 0.4)!)
    ctx.setLineWidth(1.2 * scale)
    for (x1, x2, y) in [(38.0, 82.0, 106.0), (40, 80, 118), (43, 77, 130), (47, 73, 143), (52, 68, 158)] {
        ctx.move(to: p(x1, y))
        ctx.addLine(to: p(x2, y))
    }
    ctx.strokePath()
    ctx.restoreGState()

    ctx.setLineCap(.round)

    ctx.setStrokeColor(coneStroke.cg)
    ctx.setLineWidth(2 * scale)
    ctx.move(to: p(36, 96))
    ctx.addLine(to: p(60, 190))
    ctx.addLine(to: p(84, 96))
    ctx.strokePath()

    for scoop in scoops {
        let center = p(scoop.center.x, scoop.center.y)
        let radius = scoop.radius * scale
        let rect = CGRect(x: center.x - radius, y: center.y - radius, width: radius * 2, height: radius * 2)
        ctx.saveGState()
        ctx.addEllipse(in: rect)
        ctx.clip()
        let radial = CGGradient(
            colorsSpace: CGColorSpace(name: CGColorSpace.sRGB),
            colors: [scoop.light.cg, scoop.dark.cg] as CFArray,
            locations: [0, 1]
        )!
        let highlight = CGPoint(x: rect.minX + rect.width * 0.45, y: rect.maxY - rect.height * 0.38)
        ctx.drawRadialGradient(
            radial, startCenter: highlight, startRadius: 0,
            endCenter: highlight, endRadius: radius * 1.1, options: [.drawsAfterEndLocation]
        )
        ctx.restoreGState()
        ctx.setStrokeColor(scoop.dark.cg.copy(alpha: 0.85)!)
        ctx.setLineWidth(1.8 * scale)
        ctx.strokeEllipse(in: rect)
    }

    ctx.setStrokeColor(drip.cg)
    ctx.setLineWidth(2.5 * scale)
    ctx.move(to: p(50, 68))
    ctx.addQuadCurve(to: p(50, 82), control: p(48, 76))
    ctx.strokePath()
    ctx.setLineWidth(2 * scale)
    ctx.move(to: p(71, 62))
    ctx.addQuadCurve(to: p(72, 78), control: p(74, 70))
    ctx.strokePath()

    let cherryRadius = 5.5 * scale
    let cherryCenter = p(60, 9)
    let cherryRect = CGRect(
        x: cherryCenter.x - cherryRadius, y: cherryCenter.y - cherryRadius,
        width: cherryRadius * 2, height: cherryRadius * 2
    )
    ctx.setFillColor(RGB(hex: 0xC8203C).cg)
    ctx.fillEllipse(in: cherryRect)
    ctx.setStrokeColor(RGB(hex: 0x7A0A1A).cg)
    ctx.setLineWidth(1.2 * scale)
    ctx.strokeEllipse(in: cherryRect)
    ctx.setLineWidth(1.5 * scale)
    ctx.move(to: p(60, 9))
    ctx.addQuadCurve(to: p(70, 7), control: p(66, 4))
    ctx.strokePath()
}

func renderPNG(
    width: Int, height: Int, opaque: Bool = false, to path: String,
    draw: (CGContext) -> Void) throws {
    let ctx = CGContext(
        data: nil, width: width, height: height, bitsPerComponent: 8, bytesPerRow: 0,
        space: CGColorSpace(name: CGColorSpace.sRGB)!,
        bitmapInfo: (opaque ? CGImageAlphaInfo.noneSkipLast : .premultipliedLast).rawValue
    )!
    draw(ctx)
    let rep = NSBitmapImageRep(cgImage: ctx.makeImage()!)
    guard let png = rep.representation(using: .png, properties: [:]) else {
        throw CocoaError(.fileWriteUnknown)
    }
    try png.write(to: URL(fileURLWithPath: path))
    print("Wrote \(path)")
}

let assets = "ScoopLab/Resources/Assets.xcassets"

// App icon: opaque, cone centred at 80% of the canvas height.
let iconSize = 1024
let iconScale: CGFloat = 4.0
try renderPNG(width: iconSize, height: iconSize, opaque: true, to: "\(assets)/AppIcon.appiconset/AppIcon.png") { ctx in
    ctx.setFillColor(background.cg)
    ctx.fill(CGRect(x: 0, y: 0, width: iconSize, height: iconSize))
    let origin = CGPoint(
        x: (CGFloat(iconSize) - 120 * iconScale) / 2,
        y: (CGFloat(iconSize) - 200 * iconScale) / 2
    )
    drawCone(in: ctx, origin: origin, scale: iconScale)
}

// Launch logo: transparent, 72 x 120 pt.
for pixelScale in [2, 3] {
    let scale = CGFloat(pixelScale) * 0.6
    try renderPNG(
        width: Int(120 * scale), height: Int(200 * scale),
        to: "\(assets)/LaunchLogo.imageset/LaunchLogo@\(pixelScale)x.png"
    ) { ctx in
        drawCone(in: ctx, origin: .zero, scale: scale)
    }
}
