import SwiftUI

struct TableCard: View {
    let titleKey: LocalizedStringKey
    let whenKey: LocalizedStringKey
    let hostName: String
    let categoryName: String
    let seatsOpen: Int

    var body: some View {
        VStack(alignment: .leading, spacing: HearthTokens.separation) {
            HStack(alignment: .firstTextBaseline) {
                Text(whenKey)
                    .font(HearthTokens.caption)
                    .foregroundStyle(HearthTokens.accent)
                Spacer(minLength: HearthTokens.spaceSM)
                SeatPill(seatsOpen: seatsOpen)
            }
            Text(titleKey)
                .font(HearthTokens.title)
                .foregroundStyle(HearthTokens.textPrimary)
            Text(hostName)
                .font(HearthTokens.body)
                .foregroundStyle(HearthTokens.textSecondary)
            Text(categoryName)
                .font(HearthTokens.caption)
                .foregroundStyle(HearthTokens.textPrimary)
                .padding(.horizontal, HearthTokens.spaceSM)
                .padding(.vertical, HearthTokens.spaceXS)
                .background(HearthTokens.accentSoft)
                .clipShape(Capsule())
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
