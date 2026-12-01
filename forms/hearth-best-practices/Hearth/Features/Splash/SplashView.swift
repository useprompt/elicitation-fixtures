import SwiftUI

struct SplashView: View {
    let enter: () -> Void

    var body: some View {
        ScreenBackground {
            VStack(alignment: .leading, spacing: HearthTokens.spaceLG) {
                Spacer()
                Text("hearth.splash.brand")
                    .font(HearthTokens.display)
                    .foregroundStyle(HearthTokens.textPrimary)
                Rectangle()
                    .fill(HearthTokens.accent)
                    .frame(width: HearthTokens.spaceXL, height: HearthTokens.rule)
                Text("hearth.splash.tagline")
                    .font(HearthTokens.body)
                    .foregroundStyle(HearthTokens.textSecondary)
                Spacer()
                PrimaryButton(titleKey: "hearth.splash.continue", action: enter)
            }
            .padding(HearthTokens.spaceLG)
        }
    }
}
