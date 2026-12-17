import SwiftUI

enum FieldLabelRole {
    case outer
    case inner

    var font: Font {
        switch self {
        case .outer: HearthTokens.section
        case .inner: HearthTokens.caption
        }
    }
}

struct FormScaffold<Content: View>: View {
    let primaryTitleKey: LocalizedStringKey
    var secondaryTitleKey: LocalizedStringKey?
    var isPrimaryEnabled: Bool = true
    var isPrimaryLoading: Bool = false
    var scrollTarget: Binding<String?> = .constant(nil)
    let primaryAction: () -> Void
    var secondaryAction: (() -> Void)?
    @ViewBuilder var content: () -> Content

    var body: some View {
        VStack(spacing: 0) {
            ScrollViewReader { proxy in
                ScrollView {
                    VStack(alignment: .leading, spacing: HearthTokens.separation) {
                        content()
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, HearthTokens.spaceLG)
                    .padding(.top, HearthTokens.spaceSM)
                    .padding(.bottom, HearthTokens.spaceLG)
                }
                .scrollDismissesKeyboard(.interactively)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .onChange(of: scrollTarget.wrappedValue) { _, target in
                    guard let target else { return }
                    withAnimation {
                        proxy.scrollTo(target, anchor: .center)
                    }
                }
            }

            VStack(spacing: HearthTokens.spaceSM) {
                PrimaryButton(
                    titleKey: primaryTitleKey,
                    isEnabled: isPrimaryEnabled,
                    isLoading: isPrimaryLoading,
                    action: primaryAction
                )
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
    var isEnabled: Bool = true
    var isLoading: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                Text(titleKey)
                    .font(HearthTokens.button)
                    .foregroundStyle(HearthTokens.onAccent)
                    .opacity(isLoading ? 0 : 1)
                if isLoading {
                    ProgressView()
                        .tint(HearthTokens.onAccent)
                }
            }
            .frame(maxWidth: .infinity, minHeight: 44)
            .padding(.vertical, HearthTokens.spaceMD)
            .background(HearthTokens.accent)
            .clipShape(RoundedRectangle(cornerRadius: HearthTokens.corner, style: .continuous))
        }
        .buttonStyle(.plain)
        .disabled(!isEnabled || isLoading)
        .accessibilityLabel(titleKey)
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

struct TextEntry<FocusValue: Hashable>: View {
    let titleKey: LocalizedStringKey
    let placeholderKey: LocalizedStringKey
    @Binding var text: String
    var requiredKey: LocalizedStringKey? = nil
    var errorKey: LocalizedStringKey? = nil
    var isReadOnly: Bool = false
    var keyboard: UIKeyboardType = .default
    var autocapitalization: TextInputAutocapitalization = .sentences
    var contentType: UITextContentType? = nil
    var submitLabel: SubmitLabel = .return
    var labelRole: FieldLabelRole = .outer
    var onSubmit: () -> Void = {}
    var focus: FocusState<FocusValue?>.Binding
    var focusValue: FocusValue

    var body: some View {
        VStack(alignment: .leading, spacing: labelRole == .outer ? HearthTokens.spaceSM : HearthTokens.spaceXS) {
            HStack(spacing: HearthTokens.spaceXS) {
                Text(titleKey)
                    .font(labelRole.font)
                    .foregroundStyle(HearthTokens.textSecondary)
                if let requiredKey {
                    Text(requiredKey)
                        .font(labelRole.font)
                        .foregroundStyle(HearthTokens.danger)
                }
            }
            TextField(placeholderKey, text: $text)
                .font(HearthTokens.body)
                .foregroundStyle(HearthTokens.textPrimary)
                .padding(HearthTokens.spaceSM)
                .frame(minHeight: 44)
                .background(HearthTokens.backgroundLift)
                .clipShape(RoundedRectangle(cornerRadius: HearthTokens.cornerSmall, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: HearthTokens.cornerSmall, style: .continuous)
                        .stroke(HearthTokens.stroke, lineWidth: 1)
                )
                .keyboardType(keyboard)
                .textInputAutocapitalization(autocapitalization)
                .textContentType(contentType)
                .submitLabel(submitLabel)
                .focused(focus, equals: focusValue)
                .onSubmit(onSubmit)
                .disabled(isReadOnly)
                .accessibilityLabel(titleKey)
            if let errorKey {
                Text(errorKey)
                    .font(HearthTokens.caption)
                    .foregroundStyle(HearthTokens.danger)
            }
        }
    }
}

struct LongTextEntry<FocusValue: Hashable>: View {
    let titleKey: LocalizedStringKey
    let placeholderKey: LocalizedStringKey
    @Binding var text: String
    var requiredKey: LocalizedStringKey? = nil
    var errorKey: LocalizedStringKey? = nil
    var isReadOnly: Bool = false
    var maxLength: Int? = nil
    var remainingKey: LocalizedStringKey? = nil
    var onSubmit: () -> Void = {}
    var focus: FocusState<FocusValue?>.Binding
    var focusValue: FocusValue

    var body: some View {
        VStack(alignment: .leading, spacing: HearthTokens.spaceSM) {
            HStack(spacing: HearthTokens.spaceXS) {
                Text(titleKey)
                    .font(HearthTokens.section)
                    .foregroundStyle(HearthTokens.textSecondary)
                if let requiredKey {
                    Text(requiredKey)
                        .font(HearthTokens.section)
                        .foregroundStyle(HearthTokens.danger)
                }
            }
            ZStack(alignment: .topLeading) {
                if text.isEmpty {
                    Text(placeholderKey)
                        .font(HearthTokens.body)
                        .foregroundStyle(HearthTokens.textSecondary)
                        .padding(.horizontal, HearthTokens.spaceSM)
                        .padding(.vertical, HearthTokens.spaceSM + 8)
                        .allowsHitTesting(false)
                }
                TextEditor(text: $text)
                    .font(HearthTokens.body)
                    .foregroundStyle(HearthTokens.textPrimary)
                    .scrollContentBackground(.hidden)
                    .frame(minHeight: 120)
                    .padding(HearthTokens.spaceSM)
                    .focused(focus, equals: focusValue)
                    .disabled(isReadOnly)
            }
            .background(HearthTokens.backgroundLift)
            .clipShape(RoundedRectangle(cornerRadius: HearthTokens.cornerSmall, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: HearthTokens.cornerSmall, style: .continuous)
                    .stroke(HearthTokens.stroke, lineWidth: 1)
            )
            .accessibilityLabel(titleKey)
            .onChange(of: text) { _, newValue in
                guard newValue.hasSuffix("\n") else { return }
                text.removeLast()
                onSubmit()
            }
            if let maxLength {
                Text("\(max(0, maxLength - text.count))")
                    .font(HearthTokens.caption)
                    .foregroundStyle(HearthTokens.textSecondary)
                    .frame(maxWidth: .infinity, alignment: .trailing)
                    .accessibilityLabel(remainingKey ?? "")
            }
            if let errorKey {
                Text(errorKey)
                    .font(HearthTokens.caption)
                    .foregroundStyle(HearthTokens.danger)
            }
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
