import StoreKit
import SwiftData
import SwiftUI

struct FlavorCardView: View {
    let flavor: Flavor
    var ordinal: Int?
    var showActions: Bool = true

    @Environment(\.modelContext) private var modelContext
    @Environment(\.requestReview) private var requestReview
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @AppStorage("hasRequestedReview") private var hasRequestedReview = false
    @Query private var allFavorites: [FavoriteFlavor]
    @State private var shareImage: UIImage?
    @State private var isSharePresented = false
    @State private var actionError: String?
    @State private var favoritePulse = false

    private var isFavorited: Bool {
        allFavorites.contains { $0.id == flavor.id }
    }

    private var tint: Color { flavor.palette.scoopBottom.darkColor }

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.spacing4) {
            header
            Divider().opacity(0.4)
            buildGrid
            whyBlock
            if showActions { actionRow }
            if let actionError {
                Text(actionError)
                    .font(AppTheme.body(size: 13, relativeTo: .footnote))
                    .foregroundStyle(.red)
            }
        }
        .padding(AppTheme.spacing5)
        .background(RoundedRectangle(cornerRadius: AppTheme.radiusL).fill(AppTheme.cardSurface))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.radiusL)
                .stroke(tint.opacity(0.2), lineWidth: 1)
        )
        .sheet(isPresented: $isSharePresented) {
            if let shareImage { ShareSheet(items: [shareImage]) }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: AppTheme.spacing2) {
            if let ordinal {
                Text(String(format: "#%02d", ordinal))
                    .font(AppTheme.body(size: 12, weight: .semibold, relativeTo: .caption))
                    .monospacedDigit()
                    .foregroundStyle(.secondary).tracking(2)
                    .accessibilityLabel("Flavor \(ordinal)")
            }
            Text(flavor.name)
                .font(AppTheme.display(size: 28, weight: .semibold))
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
            FlowLayout(spacing: AppTheme.spacing2) {
                ForEach(flavor.tags, id: \.self) { tag in
                    TagChip(label: tag, tint: tint)
                }
            }
        }
    }

    private var buildGrid: some View {
        VStack(alignment: .leading, spacing: AppTheme.spacing3) {
            buildRow(label: "Base", value: flavor.base)
            buildRow(label: "Primary Flavor", value: flavor.primary)
            buildRow(label: "Disruptor", value: flavor.disruptor)
            buildRow(label: "Texture", value: flavor.texture)
            buildRow(label: "Aroma", value: flavor.aroma)
        }
    }

    private func buildRow(label: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(label.uppercased())
                .font(AppTheme.body(size: 10, weight: .semibold, relativeTo: .caption2))
                .foregroundStyle(.secondary).tracking(1)
            Text(value)
                .font(AppTheme.body(size: 15))
                .fixedSize(horizontal: false, vertical: true)
        }
        .accessibilityElement(children: .combine)
    }

    private var whyBlock: some View {
        VStack(alignment: .leading, spacing: AppTheme.spacing2) {
            Text("WHY IT WORKS")
                .font(AppTheme.body(size: 10, weight: .semibold, relativeTo: .caption2))
                .foregroundStyle(.secondary).tracking(1)
            Text(flavor.why)
                .font(AppTheme.body(size: 14, relativeTo: .callout))
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(AppTheme.spacing3)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: AppTheme.radiusM)
                .fill(flavor.palette.scoopBottom.lightColor.opacity(0.18))
        )
        .accessibilityElement(children: .combine)
    }

    private var actionRow: some View {
        HStack(spacing: AppTheme.spacing3) {
            Button(action: toggleFavorite) {
                Label(
                    isFavorited ? "Saved" : "Save",
                    systemImage: isFavorited ? "heart.fill" : "heart"
                )
                .contentTransition(.symbolEffect(.replace))
                .font(AppTheme.body(size: 14, weight: .medium))
                .frame(minHeight: AppTheme.minimumTouchTarget)
            }
            .buttonStyle(.bordered)
            .tint(tint)
            .scaleEffect(favoritePulse ? 1.08 : 1)
            .accessibilityLabel(isFavorited ? "Remove from Favorites" : "Save to Favorites")

            Button(action: prepareShare) {
                Label("Share", systemImage: "square.and.arrow.up")
                    .font(AppTheme.body(size: 14, weight: .medium))
                    .frame(minHeight: AppTheme.minimumTouchTarget)
            }
            .buttonStyle(.bordered)
            .tint(.primary)
            .accessibilityLabel("Share Recipe Card")
            .accessibilityHint("Creates an image of this flavor to share")

            Spacer()

            if flavor.origin == .generated {
                TagChip(label: "AI", tint: AppTheme.labTint)
                    .accessibilityLabel("Invented by the AI Lab")
            }
        }
    }

    private func toggleFavorite() {
        do {
            let result = try FavoritesStore.toggle(flavor, in: modelContext)
            actionError = nil
            Haptics.toggle()
            pulseFavorite()
            if FavoritesStore.shouldRequestReview(
                after: result,
                alreadyRequested: hasRequestedReview
            ) {
                hasRequestedReview = true
                requestReview()
            }
        } catch {
            actionError = "Couldn't update Favorites. Try again."
            Haptics.error()
        }
    }

    private func pulseFavorite() {
        guard !reduceMotion else { return }
        withAnimation(.easeOut(duration: 0.12)) { favoritePulse = true }
        withAnimation(.easeIn(duration: 0.14).delay(0.12)) { favoritePulse = false }
    }

    private func prepareShare() {
        let canvas = ShareCardCanvas(flavor: flavor)
        guard let image = ShareImageRenderer.render(canvas, size: ShareCardCanvas.size) else {
            actionError = "Couldn't create the share image. Try again."
            return
        }
        actionError = nil
        shareImage = image
        isSharePresented = true
    }
}

struct ShareSheet: UIViewControllerRepresentable {
    let items: [Any]

    func makeUIViewController(context _: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }

    func updateUIViewController(_: UIActivityViewController, context _: Context) {}
}
