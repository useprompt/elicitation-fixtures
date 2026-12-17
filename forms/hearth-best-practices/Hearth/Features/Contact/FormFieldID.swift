import Foundation

enum FormFieldID: String, Hashable, CaseIterable {
    case topic
    case name
    case email
    case message

    var isRequiredForSubmit: Bool {
        switch self {
        case .topic, .name, .email, .message:
            return true
        }
    }
}
