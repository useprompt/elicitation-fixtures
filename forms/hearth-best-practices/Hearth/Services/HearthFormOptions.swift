import Foundation

struct HearthFormOptions: FormOptionsPort {
    func options(id: String, arguments: [String: String]) async throws -> [FormOption] {
        guard id == "topic" else { return [] }
        return [
            FormOption(label: "Contact", value: "contact"),
            FormOption(label: "Support", value: "support"),
        ]
    }
}
