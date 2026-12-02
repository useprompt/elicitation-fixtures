import SwiftUI

struct ChoiceChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(HearthTokens.caption)
                .foregroundStyle(isSelected ? HearthTokens.onAccent : HearthTokens.textPrimary)
                .lineLimit(1)
                .padding(.horizontal, HearthTokens.spaceSM)
                .padding(.vertical, HearthTokens.spaceXS)
                .background(isSelected ? HearthTokens.accent : HearthTokens.surface)
                .clipShape(Capsule())
                .overlay(
                    Capsule()
                        .stroke(isSelected ? HearthTokens.accent : HearthTokens.stroke, lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }
}
