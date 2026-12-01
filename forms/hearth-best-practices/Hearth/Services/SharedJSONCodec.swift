import Foundation

struct SharedJSONCodec {
    let encoder: JSONEncoder
    let decoder: JSONDecoder

    init() {
        let encoder = JSONEncoder()
        encoder.keyEncodingStrategy = .useDefaultKeys
        encoder.outputFormatting = [.sortedKeys]
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .useDefaultKeys
        self.encoder = encoder
        self.decoder = decoder
    }
}
