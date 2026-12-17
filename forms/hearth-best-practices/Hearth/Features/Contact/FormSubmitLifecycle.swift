import Foundation

extension FormValues {
    var requiredForSubmit: [FormFieldID] {
        FormFieldID.allCases.filter(\.isRequiredForSubmit)
    }

    var submitAllowed: Bool {
        requiredForSubmit.allSatisfy { fieldIsPresent($0) }
    }

    func fieldIsPresent(_ id: FormFieldID) -> Bool {
        switch id {
        case .topic:
            topic.isPresent
        case .name:
            name.isPresent
        case .email:
            email.isPresent
        case .message:
            message.isPresent
        }
    }

    mutating func validateOnFirstSubmit() -> [FormFieldID: LocalizableTextData] {
        didAttemptSubmit = true
        fieldErrors = collectErrors()
        return fieldErrors
    }

    mutating func revalidateOnChange(field: FormFieldID) -> [FormFieldID: LocalizableTextData] {
        fieldErrors[field] = nil
        guard didAttemptSubmit else { return fieldErrors }
        fieldErrors = collectErrors()
        return fieldErrors
    }

    mutating func clearBeforeNetwork() {
        fieldErrors = [:]
        generalError = nil
    }

    private func collectErrors() -> [FormFieldID: LocalizableTextData] {
        var found: [FormFieldID: LocalizableTextData] = [:]
        if let error = topic.validationError {
            found[.topic] = LocalizableTextData(key: error.id, copy: error.copy)
        }
        if let error = name.validationError {
            found[.name] = LocalizableTextData(key: error.id, copy: error.copy)
        }
        if let error = email.validationError {
            found[.email] = LocalizableTextData(
                key: "hearth.contact.email.error.format",
                copy: error.copy
            )
        }
        if let error = message.validationError {
            found[.message] = LocalizableTextData(
                key: "hearth.contact.message.error.length",
                copy: error.copy
            )
        }
        return found
    }
}
