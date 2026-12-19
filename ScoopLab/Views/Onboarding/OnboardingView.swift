import SwiftUI

struct OnboardingView: View {
    @AppStorage("hasOnboarded") private var hasOnboarded: Bool = false
    @State private var page = 0

    var body: some View {
        VStack {
            TabView(selection: $page) {
                pageContent(
                    icon: "wand.and.stars",
                    title: "Experimental Flavors",
                    body: "30 hand-designed ice cream concepts pulled from global pantries, fermentation, smoke, and unexpected pairings."
                ).tag(0)
                pageContent(
                    icon: "cpu",
                    title: "AI Lab",
                    body: "Generate brand-new flavors on demand. Add an Anthropic API key in Settings to unlock infinite invention."
                ).tag(1)
                pageContent(
                    icon: "heart.text.square",
                    title: "Save & Share",
                    body: "Favorite the ones you love, and share beautiful recipe cards with friends or your kitchen team."
                ).tag(2)
            }
            .tabViewStyle(.page)
            .indexViewStyle(.page(backgroundDisplayMode: .always))

            Button(action: finish) {
                Text(page == 2 ? "Start Scooping" : "Continue")
                    .font(AppTheme.body(size: 16, weight: .semibold))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, AppTheme.spacing3)
            }
            .buttonStyle(.borderedProminent)
            .tint(.accentColor)
            .padding(.horizontal, AppTheme.spacing5)
            .padding(.bottom, AppTheme.spacing5)
        }
        .background(AppTheme.pageBackground.ignoresSafeArea())
    }

    private func pageContent(icon: String, title: String, body: String) -> some View {
        VStack(spacing: AppTheme.spacing4) {
            Spacer()
            Image(systemName: icon)
                .font(.system(size: 64, weight: .light))
                .foregroundStyle(Color.accentColor)
                .accessibilityHidden(true)
            Text(title)
                .font(AppTheme.display(size: 28, weight: .semibold))
                .multilineTextAlignment(.center)
            Text(body)
                .font(AppTheme.body(size: 15))
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, AppTheme.spacing6)
            Spacer()
        }
    }

    private func finish() {
        if page < 2 {
            withAnimation { page += 1 }
        } else {
            hasOnboarded = true
        }
    }
}
