import SwiftUI

struct SettingsRow: View {
    let titleKey: LocalizedStringKey
    let systemImage: String

    var body: some View {
        HStack(spacing: HearthTokens.spaceSM) {
            Image(systemName: systemImage)
                .font(HearthTokens.body)
                .foregroundStyle(HearthTokens.accent)
                .frame(width: HearthTokens.spaceLG)
            Text(titleKey)
                .font(HearthTokens.body)
                .foregroundStyle(HearthTokens.textPrimary)
            Spacer(minLength: HearthTokens.spaceSM)
        }
        .padding(HearthTokens.spaceMD)
        .background(HearthTokens.surface)
        .clipShape(RoundedRectangle(cornerRadius: HearthTokens.corner, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: HearthTokens.corner, style: .continuous)
                .stroke(HearthTokens.stroke, lineWidth: 1)
        )
    }
}
