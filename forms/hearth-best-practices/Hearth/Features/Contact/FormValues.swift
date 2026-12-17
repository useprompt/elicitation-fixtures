import Foundation

struct FormValues {
    var topic: Topic
    var name: Name
    var email: Email
    var message: Message
    var didAttemptSubmit = false
    var isSubmitting = false
    var fieldErrors: [FormFieldID: LocalizableTextData] = [:]
    var generalError: LocalizableTextData?

    static func empty() -> FormValues {
        FormValues(
            topic: Topic(raw: ""),
            name: Name(raw: "", firstName: FirstName(raw: ""), lastName: LastName(raw: "")),
            email: Email(raw: ""),
            message: Message(raw: "")
        )
    }
}
