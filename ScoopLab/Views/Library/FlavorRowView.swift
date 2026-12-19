import SwiftUI

struct FlavorRowView: View {
    let flavor: Flavor

    var body: some View {
        HStack(spacing: AppTheme.spacing4) {
            VStack(spacing: 0) {
                band(flavor.palette.scoopTop)
                band(flavor.palette.scoopMiddle)
                band(flavor.palette.scoopBottom)
            }
            .frame(width: 44, height: 56)
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.radiusS))
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.radiusS)
                    .stroke(.primary.opacity(0.1), lineWidth: 0.5)
            )
            VStack(alignment: .leading, spacing: AppTheme.spacing1) {
                Text(flavor.name)
                    .font(AppTheme.display(size: 17, weight: .medium))
                    .lineLimit(1)
                Text(flavor.tags.joined(separator: " · "))
                    .font(AppTheme.body(size: 12))
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
            Spacer()
        }
        .padding(.vertical, AppTheme.spacing2)
        .contentShape(Rectangle())
    }

    private func band(_ pair: ColorPair) -> some View {
        LinearGradient(
            colors: [pair.lightColor, pair.darkColor],
            startPoint: .top,
            endPoint: .bottom
        )
    }
}
