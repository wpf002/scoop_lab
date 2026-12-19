//
//  ShareCardCanvas.swift
//  ScoopLab
//
//  9:16 share canvas (Instagram Stories, Messages). Separate from
//  FlavorCardView so share output doesn't shift when we tweak the in-app card.
//  Fixed sizes on purpose: the PNG must render identically at any Dynamic Type.
//

import SwiftUI

struct ShareCardCanvas: View {
    static let size = CGSize(width: 900, height: 1600)

    let flavor: Flavor

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [flavor.palette.scoopTop.lightColor, flavor.palette.scoopBottom.darkColor],
                startPoint: .topLeading, endPoint: .bottomTrailing
            )

            VStack(spacing: 24) {
                Text("SCOOP LAB")
                    .font(.custom(AppTheme.FontName.dmSans(.semibold), fixedSize: 28))
                    .tracking(4)
                    .foregroundStyle(.white.opacity(0.9))
                    .padding(.top, 60)

                ConeView(palette: flavor.palette, isPressed: false)
                    .frame(width: 280, height: 460)

                VStack(spacing: 12) {
                    Text(flavor.name)
                        .font(.custom(AppTheme.FontName.fraunces(.semibold), fixedSize: 56))
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 40)
                    Text(flavor.tags.joined(separator: " · "))
                        .font(.custom(AppTheme.FontName.dmSans(.medium), fixedSize: 18))
                        .foregroundStyle(.white.opacity(0.85))
                        .tracking(1)
                }

                Spacer()

                Text("scooplab.app")
                    .font(.custom(AppTheme.FontName.dmSans(.medium), fixedSize: 14))
                    .tracking(2)
                    .foregroundStyle(.white.opacity(0.7))
                    .padding(.bottom, 60)
            }
        }
        .environment(\.colorScheme, .light)
    }
}
