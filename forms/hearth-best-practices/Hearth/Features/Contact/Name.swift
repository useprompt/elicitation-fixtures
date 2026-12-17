import Foundation

struct FirstName {
    var raw: String

    var validationError: ValidationError? {
        nil
    }
}

struct LastName {
    var raw: String

    var validationError: ValidationError? {
        nil
    }
}

struct Name {
    var raw: String
    var firstName: FirstName
    var lastName: LastName

    var label: String { "Name" }
    var labelShown: Bool { true }
    var key: String { "name" }
    var required: Bool { true }
    var readOnly: Bool { false }
    var middlePresence: Bool { false }
    var prefixPresence: Bool { false }
    var suffixPresence: Bool { false }
    var streetLine2Presence: Bool { false }
    var partsOrder: [String] { ["first_name", "last_name"] }

    var isPresent: Bool {
        !firstName.raw.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && !lastName.raw.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var validationError: ValidationError? {
        nil
    }
}
