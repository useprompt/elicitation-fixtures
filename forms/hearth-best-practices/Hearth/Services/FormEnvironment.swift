import SwiftUI

private struct MissingFormOptions: FormOptionsPort {
    func options(id: String, arguments: [String: String]) async throws -> [FormOption] {
        []
    }
}

private struct MissingContactSubmit: ContactSubmitPort {
    func submit(_ values: FormValues) async throws {}
}

private struct FormOptionsPortKey: EnvironmentKey {
    static let defaultValue: any FormOptionsPort = MissingFormOptions()
}

private struct ContactSubmitPortKey: EnvironmentKey {
    static let defaultValue: any ContactSubmitPort = MissingContactSubmit()
}

extension EnvironmentValues {
    var formOptionsPort: any FormOptionsPort {
        get { self[FormOptionsPortKey.self] }
        set { self[FormOptionsPortKey.self] = newValue }
    }

    var contactSubmitPort: any ContactSubmitPort {
        get { self[ContactSubmitPortKey.self] }
        set { self[ContactSubmitPortKey.self] = newValue }
    }
}
