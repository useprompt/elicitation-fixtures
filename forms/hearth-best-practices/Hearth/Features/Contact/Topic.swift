import Foundation

struct Topic {
    var raw: String

    var label: String { "Topic" }
    var labelShown: Bool { true }
    var key: String { "topic" }
    var required: Bool { true }
    var requiredIndicator: Bool { true }
    var readOnly: Bool { false }
    var initialValue: String { "" }
    var choicesSource: String { "static" }
    var datasourceId: String { "" }
    var clarification: String { "" }
    var choiceControl: String { "segmented" }
    var unselectedLabel: String { "" }

    var isPresent: Bool {
        !raw.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var validationError: ValidationError? {
        nil
    }
}
