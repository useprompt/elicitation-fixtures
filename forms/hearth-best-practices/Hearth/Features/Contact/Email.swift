import Foundation

struct Email {
    var raw: String

    var placeholderKind: String { "intent" }
    var placeholderCustom: String { "" }
    var format: String { #"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"# }
    var label: String { "Email" }
    var labelShown: Bool { true }
    var key: String { "email" }
    var required: Bool { true }
    var requiredIndicator: Bool { true }
    var readOnly: Bool { false }
    var initialValue: String { "" }
    var keyboard: String { "email_keyboard" }
    var autocapital: String { "none" }
    var autofill: String { "Email address" }

    var isPresent: Bool {
        !raw.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var validationError: ValidationError? {
        if raw.range(of: format, options: .regularExpression) == nil {
            return ValidationError(id: "emailFormatError", copy: "Enter a valid email address.")
        }
        return nil
    }
}
