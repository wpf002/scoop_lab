import SwiftUI

struct TagChip: View {
    let label: String
    var tint: Color = .accentColor

    var body: some View {
        Text(label)
            .font(AppTheme.body(size: 11, weight: .medium, relativeTo: .caption2))
            .padding(.horizontal, AppTheme.spacing3)
            .padding(.vertical, AppTheme.spacing1)
            .background(Capsule().fill(tint.opacity(0.15)))
            .overlay(Capsule().stroke(tint.opacity(0.4), lineWidth: 0.5))
            .foregroundStyle(tint)
            .accessibilityLabel("Tag: \(label)")
    }
}
