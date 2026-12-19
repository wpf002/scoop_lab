import SwiftUI

@MainActor
enum ShareImageRenderer {
    /// Instagram Stories width. Rendering at this pixel width keeps share PNGs
    /// sharp without the 3x-screen-scale memory cost.
    static let targetPixelWidth: CGFloat = 1080

    static func render(_ view: some View, size: CGSize) -> UIImage? {
        let renderer = ImageRenderer(content: view.frame(width: size.width, height: size.height))
        renderer.scale = targetPixelWidth / size.width
        return renderer.uiImage
    }
}
