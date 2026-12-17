import SwiftUI

@main
struct HearthApp: App {
    @StateObject private var store: ClubStore
    private let codec: HearthJSONCodec
    private let contactSubmit: HearthContactSubmit

    init() {
        let store = ClubStore()
        let codec = HearthJSONCodec()
        let config = HearthNetworkConfig(
            contactEndpoint: URL(string: "https://hearth.club/contact")!
        )
        _store = StateObject(wrappedValue: store)
        self.codec = codec
        contactSubmit = HearthContactSubmit(config: config, codec: codec, store: store)
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(store)
                .environment(\.formOptionsPort, HearthFormOptions())
                .environment(\.contactSubmitPort, contactSubmit)
        }
    }
}
