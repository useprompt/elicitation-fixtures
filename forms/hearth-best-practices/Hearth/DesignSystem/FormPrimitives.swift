import SwiftUI

struct FormScaffold<Content: View>: View {
    let primaryTitleKey: LocalizedStringKey
    var secondaryTitleKey: LocalizedStringKey?
    let primaryAction: () -> Void
    var secondaryAction: (() -> Void)?
    @ViewBuilder var content: () -> Content

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: HearthTokens.separation) {
                    content()
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, HearthTokens.spaceLG)
                .padding(.top, HearthTokens.spaceSM)
                .padding(.bottom, HearthTokens.spaceLG)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)

            VStack(spacing: HearthTokens.spaceSM) {
                PrimaryButton(titleKey: primaryTitleKey, action: primaryAction)
                if let secondaryTitleKey, let secondaryAction {
                    SecondaryButton(titleKey: secondaryTitleKey, action: secondaryAction)
                }
            }
            .padding(.horizontal, HearthTokens.spaceLG)
            .padding(.top, HearthTokens.spaceSM)
            .padding(.bottom, HearthTokens.spaceMD)
            .background(HearthTokens.backgroundLift)
        }
        .background(HearthTokens.background.ignoresSafeArea())
    }
}

struct PrimaryButton: View {
    let titleKey: LocalizedStringKey
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(titleKey)
                .font(HearthTokens.button)
                .foregroundStyle(HearthTokens.onAccent)
                .frame(maxWidth: .infinity)
                .padding(.vertical, HearthTokens.spaceMD)
                .background(HearthTokens.accent)
                .clipShape(RoundedRectangle(cornerRadius: HearthTokens.corner, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

struct SecondaryButton: View {
    let titleKey: LocalizedStringKey
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(titleKey)
                .font(HearthTokens.button)
                .foregroundStyle(HearthTokens.textPrimary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, HearthTokens.spaceMD)
                .background(HearthTokens.surface)
                .clipShape(RoundedRectangle(cornerRadius: HearthTokens.corner, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: HearthTokens.corner, style: .continuous)
                        .stroke(HearthTokens.stroke, lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }
}

struct TextEntry: View {
    let titleKey: LocalizedStringKey
    let placeholderKey: LocalizedStringKey
    @Binding var text: String

    var body: some View {
        VStack(alignment: .leading, spacing: HearthTokens.spaceXS) {
            Text(titleKey)
                .font(HearthTokens.caption)
                .foregroundStyle(HearthTokens.textSecondary)
            TextField(placeholderKey, text: $text)
                .font(HearthTokens.body)
                .foregroundStyle(HearthTokens.textPrimary)
                .padding(HearthTokens.spaceSM)
                .background(HearthTokens.backgroundLift)
                .clipShape(RoundedRectangle(cornerRadius: HearthTokens.cornerSmall, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: HearthTokens.cornerSmall, style: .continuous)
                        .stroke(HearthTokens.stroke, lineWidth: 1)
                )
        }
    }
}

struct SecureEntry: View {
    let titleKey: LocalizedStringKey
    let placeholderKey: LocalizedStringKey
    @Binding var text: String

    var body: some View {
        VStack(alignment: .leading, spacing: HearthTokens.spaceXS) {
            Text(titleKey)
                .font(HearthTokens.caption)
                .foregroundStyle(HearthTokens.textSecondary)
            SecureField(placeholderKey, text: $text)
                .font(HearthTokens.body)
                .foregroundStyle(HearthTokens.textPrimary)
                .padding(HearthTokens.spaceSM)
                .background(HearthTokens.backgroundLift)
                .clipShape(RoundedRectangle(cornerRadius: HearthTokens.cornerSmall, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: HearthTokens.cornerSmall, style: .continuous)
                        .stroke(HearthTokens.stroke, lineWidth: 1)
                )
        }
    }
}

struct ErrorBanner: View {
    let messageKey: LocalizedStringKey

    var body: some View {
        Text(messageKey)
            .font(HearthTokens.caption)
            .foregroundStyle(HearthTokens.danger)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(HearthTokens.spaceSM)
            .background(HearthTokens.dangerSoft)
            .clipShape(RoundedRectangle(cornerRadius: HearthTokens.cornerSmall, style: .continuous))
    }
}
