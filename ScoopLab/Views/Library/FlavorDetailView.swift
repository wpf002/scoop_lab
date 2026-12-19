import SwiftUI

struct FlavorDetailView: View {
    let flavor: Flavor

    var body: some View {
        ScrollView {
            VStack(spacing: AppTheme.spacing5) {
                ConeView(palette: flavor.palette, isPressed: false)
                    .frame(maxWidth: 220, maxHeight: 320)
                    .padding(.top, AppTheme.spacing4)
                FlavorCardView(flavor: flavor)
                    .padding(.horizontal, AppTheme.spacing4)
            }
            .padding(.bottom, AppTheme.spacing7)
        }
        .background(AppTheme.pageBackground.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
    }
}
