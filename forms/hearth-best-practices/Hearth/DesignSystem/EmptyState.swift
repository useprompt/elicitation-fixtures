import SwiftUI

struct EmptyState: View {
    let titleKey: LocalizedStringKey
    let messageKey: LocalizedStringKey

    var body: some View {
        VStack(alignment: .leading, spacing: HearthTokens.spaceSM) {
            Text(titleKey)
                .font(HearthTokens.title)
                .foregroundStyle(HearthTokens.textPrimary)
            Text(messageKey)
                .font(HearthTokens.body)
                .foregroundStyle(HearthTokens.textSecondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(HearthTokens.spaceMD)
        .background(HearthTokens.surface)
        .clipShape(RoundedRectangle(cornerRadius: HearthTokens.corner, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: HearthTokens.corner, style: .continuous)
                .stroke(HearthTokens.stroke, lineWidth: 1)
        )
    }
}
