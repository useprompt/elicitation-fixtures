import Foundation

struct Message {
    var raw: String

    var placeholderKind: String { "intent" }
    var placeholderCustom: String { "" }
    var minLength: Int { 0 }
    var maxLength: Int { 500 }
    var format: String { "" }
    var label: String { "Message" }
    var labelShown: Bool { true }
    var key: String { "message" }
    var required: Bool { true }
    var requiredIndicator: Bool { true }
    var readOnly: Bool { false }
    var initialValue: String { "" }
    var charCounter: Bool { true }

    var isPresent: Bool {
        !raw.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var validationError: ValidationError? {
        if raw.count < minLength || raw.count > maxLength {
            return ValidationError(id: "minMaxLength", copy: "Enter from 0 to 500 characters.")
        }
        return nil
    }
}
