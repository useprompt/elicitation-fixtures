import SwiftUI

private enum ContactFocus: Hashable {
    case firstName
    case lastName
    case email
    case message
}

struct ContactFormView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.formOptionsPort) private var formOptionsPort
    @Environment(\.contactSubmitPort) private var contactSubmitPort
    @State private var values = FormValues.empty()
    @State private var topicOptions: [FormOption] = []
    @State private var topicSelection: String?
    @State private var confirmSend = false
    @State private var confirmDiscard = false
    @State private var showSuccess = false
    @State private var scrollTarget: String?
    @FocusState private var focused: ContactFocus?

    var body: some View {
        FormScaffold(
            primaryTitleKey: "hearth.contact.submit",
            isPrimaryEnabled: values.submitAllowed && !values.isSubmitting,
            isPrimaryLoading: values.isSubmitting,
            scrollTarget: $scrollTarget,
            primaryAction: submitTapped
        ) {
            VStack(alignment: .leading, spacing: HearthTokens.separation) {
                Text("hearth.contact.heading")
                    .font(HearthTokens.title)
                    .foregroundStyle(HearthTokens.textPrimary)
                    .accessibilityAddTraits(.isHeader)
                    .id("heading")

                topicField
                    .id(FormFieldID.topic.rawValue)
                nameField
                    .id(FormFieldID.name.rawValue)
                emailField
                    .id(FormFieldID.email.rawValue)
                messageField
                    .id(FormFieldID.message.rawValue)

                if values.generalError != nil {
                    ErrorBanner(messageKey: "hearth.contact.error.general")
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .contentShape(Rectangle())
            .onTapGesture { focused = nil }
        }
        .navigationTitle("hearth.contact.heading")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .hearthNavigationChrome()
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button(action: leave) {
                    Image(systemName: "chevron.backward")
                        .font(HearthTokens.body)
                        .foregroundStyle(HearthTokens.accent)
                        .frame(minWidth: 44, minHeight: 44)
                }
                .accessibilityLabel("hearth.contact.back")
            }
        }
        .task { await loadTopicOptions() }
        .confirmationDialog("hearth.contact.confirm.message", isPresented: $confirmSend, titleVisibility: .visible) {
            Button("hearth.contact.submit") { Task { await confirmedSend() } }
            Button("hearth.contact.confirm.cancel", role: .cancel) {}
        }
        .confirmationDialog("hearth.contact.discard.message", isPresented: $confirmDiscard, titleVisibility: .visible) {
            Button("hearth.contact.discard.confirm", role: .destructive) { dismiss() }
            Button("hearth.contact.discard.cancel", role: .cancel) {}
        }
        .overlay(alignment: .top) {
            if showSuccess {
                Text("hearth.contact.success")
                    .font(HearthTokens.body)
                    .foregroundStyle(HearthTokens.textPrimary)
                    .padding(HearthTokens.spaceMD)
                    .background(HearthTokens.surface)
                    .clipShape(RoundedRectangle(cornerRadius: HearthTokens.corner, style: .continuous))
                    .padding(.top, HearthTokens.spaceSM)
                    .onAppear {
                        Task {
                            try? await Task.sleep(for: .seconds(2.5))
                            showSuccess = false
                        }
                    }
            }
        }
    }

    private var topicField: some View {
        VStack(alignment: .leading, spacing: HearthTokens.spaceSM) {
            HStack(spacing: HearthTokens.spaceXS) {
                Text("hearth.contact.topic.label")
                    .font(HearthTokens.section)
                    .foregroundStyle(HearthTokens.textSecondary)
                Text("hearth.contact.required")
                    .font(HearthTokens.section)
                    .foregroundStyle(HearthTokens.danger)
            }
            Picker(selection: $topicSelection) {
                ForEach(topicOptions, id: \.value) { option in
                    optionTitle(option.value).tag(Optional(option.value))
                }
            } label: {
                Text("hearth.contact.topic.label")
            }
            .pickerStyle(.segmented)
            .frame(minHeight: 44)
            .accessibilityLabel("hearth.contact.topic.label")
            .disabled(values.topic.readOnly)
            .onChange(of: topicSelection) { _, newValue in
                values.topic.raw = newValue ?? ""
                _ = values.revalidateOnChange(field: .topic)
            }
        }
    }

    @ViewBuilder
    private func optionTitle(_ value: String) -> some View {
        switch value {
        case "contact":
            Text("hearth.contact.topic.contact")
        case "support":
            Text("hearth.contact.topic.support")
        default:
            EmptyView()
        }
    }

    private var nameField: some View {
        VStack(alignment: .leading, spacing: HearthTokens.spaceSM) {
            Text("hearth.contact.name.label")
                .font(HearthTokens.section)
                .foregroundStyle(HearthTokens.textSecondary)
            TextEntry(
                titleKey: "hearth.contact.name.first.label",
                placeholderKey: "hearth.contact.name.first.placeholder",
                text: firstNameText,
                requiredKey: "hearth.contact.required",
                isReadOnly: values.name.readOnly,
                autocapitalization: .words,
                contentType: .givenName,
                submitLabel: .next,
                labelRole: .inner,
                onSubmit: { focused = .lastName },
                focus: $focused,
                focusValue: .firstName
            )
            TextEntry(
                titleKey: "hearth.contact.name.last.label",
                placeholderKey: "hearth.contact.name.last.placeholder",
                text: lastNameText,
                requiredKey: "hearth.contact.required",
                isReadOnly: values.name.readOnly,
                autocapitalization: .words,
                contentType: .familyName,
                submitLabel: .next,
                labelRole: .inner,
                onSubmit: { focused = .email },
                focus: $focused,
                focusValue: .lastName
            )
        }
    }

    private var emailField: some View {
        TextEntry(
            titleKey: "hearth.contact.email.label",
            placeholderKey: "hearth.contact.email.placeholder",
            text: emailText,
            requiredKey: "hearth.contact.required",
            errorKey: values.fieldErrors[.email] == nil ? nil : "hearth.contact.email.error.format",
            isReadOnly: values.email.readOnly,
            keyboard: .emailAddress,
            autocapitalization: .never,
            contentType: .emailAddress,
            submitLabel: .next,
            onSubmit: { focused = .message },
            focus: $focused,
            focusValue: .email
        )
    }

    private var messageField: some View {
        LongTextEntry(
            titleKey: "hearth.contact.message.label",
            placeholderKey: "hearth.contact.message.placeholder",
            text: messageText,
            requiredKey: "hearth.contact.required",
            errorKey: values.fieldErrors[.message] == nil ? nil : "hearth.contact.message.error.length",
            isReadOnly: values.message.readOnly,
            maxLength: values.message.charCounter ? values.message.maxLength : nil,
            remainingKey: "hearth.contact.message.remaining",
            onSubmit: submitFromMessage,
            focus: $focused,
            focusValue: .message
        )
    }

    private var firstNameText: Binding<String> {
        Binding(
            get: { values.name.firstName.raw },
            set: { newValue in
                values.name.firstName.raw = newValue
                syncNameRaw()
                _ = values.revalidateOnChange(field: .name)
            }
        )
    }

    private var lastNameText: Binding<String> {
        Binding(
            get: { values.name.lastName.raw },
            set: { newValue in
                values.name.lastName.raw = newValue
                syncNameRaw()
                _ = values.revalidateOnChange(field: .name)
            }
        )
    }

    private var emailText: Binding<String> {
        Binding(
            get: { values.email.raw },
            set: { newValue in
                values.email.raw = newValue
                _ = values.revalidateOnChange(field: .email)
            }
        )
    }

    private var messageText: Binding<String> {
        Binding(
            get: { values.message.raw },
            set: { newValue in
                values.message.raw = newValue
                _ = values.revalidateOnChange(field: .message)
            }
        )
    }

    private var hasInput: Bool {
        topicSelection != nil
            || !values.name.firstName.raw.isEmpty
            || !values.name.lastName.raw.isEmpty
            || !values.email.raw.isEmpty
            || !values.message.raw.isEmpty
    }

    private func syncNameRaw() {
        values.name.raw = [values.name.firstName.raw, values.name.lastName.raw]
            .filter { !$0.isEmpty }
            .joined(separator: " ")
    }

    private func loadTopicOptions() async {
        do {
            topicOptions = try await formOptionsPort.options(id: "topic", arguments: [:])
        } catch {
            values.generalError = LocalizableTextData(
                key: "hearth.contact.error.general",
                copy: "The form could not be sent."
            )
        }
    }

    private func submitTapped() {
        guard !values.isSubmitting else { return }
        guard values.submitAllowed else { return }
        let errors = values.validateOnFirstSubmit()
        guard errors.isEmpty else {
            focusFirstError()
            return
        }
        confirmSend = true
    }

    private func submitFromMessage() {
        focused = nil
        guard values.submitAllowed, !values.isSubmitting else { return }
        submitTapped()
    }

    private func confirmedSend() async {
        guard !values.isSubmitting else { return }
        values.isSubmitting = true
        values.clearBeforeNetwork()
        do {
            try await contactSubmitPort.submit(values)
            values.isSubmitting = false
            showSuccess = true
        } catch {
            values.isSubmitting = false
            values.generalError = LocalizableTextData(
                key: "hearth.contact.error.general",
                copy: "The form could not be sent."
            )
        }
    }

    private func focusFirstError() {
        let order: [FormFieldID] = [.topic, .name, .email, .message]
        guard let first = order.first(where: { values.fieldErrors[$0] != nil }) else { return }
        scrollTarget = first.rawValue
        switch first {
        case .topic:
            focused = nil
        case .name:
            focused = .firstName
        case .email:
            focused = .email
        case .message:
            focused = .message
        }
    }

    private func leave() {
        if hasInput {
            confirmDiscard = true
        } else {
            dismiss()
        }
    }
}
