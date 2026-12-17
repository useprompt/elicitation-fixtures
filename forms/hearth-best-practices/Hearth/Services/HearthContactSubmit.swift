import Foundation

struct ContactSubmitBody: Encodable {
    var topic: String
    var firstName: String
    var lastName: String
    var email: String
    var message: String
}

@MainActor
final class HearthContactSubmit: ContactSubmitPort {
    private let config: HearthNetworkConfig
    private let codec: HearthJSONCodec
    private let store: ClubStore

    init(config: HearthNetworkConfig, codec: HearthJSONCodec, store: ClubStore) {
        self.config = config
        self.codec = codec
        self.store = store
    }

    func submit(_ values: FormValues) async throws {
        let endpoint = config.contactEndpoint
        let body = ContactSubmitBody(
            topic: values.topic.raw,
            firstName: values.name.firstName.raw,
            lastName: values.name.lastName.raw,
            email: values.email.raw,
            message: values.message.raw
        )
        let payload = try codec.encoder.encode(body)
        try store.recordContact(endpoint: endpoint, payload: payload)
    }
}
