import Foundation

struct FormOption: Hashable {
    var label: String
    var value: String
}

protocol FormOptionsPort {
    func options(id: String, arguments: [String: String]) async throws -> [FormOption]
}

protocol ContactSubmitPort {
    func submit(_ values: FormValues) async throws
}
