import Foundation

struct HearthJSONCodec {
    let encoder: JSONEncoder
    let decoder: JSONDecoder

    init() {
        let encoder = JSONEncoder()
        encoder.keyEncodingStrategy = .convertToSnakeCase
        encoder.outputFormatting = [.sortedKeys]
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        self.encoder = encoder
        self.decoder = decoder
    }
}
