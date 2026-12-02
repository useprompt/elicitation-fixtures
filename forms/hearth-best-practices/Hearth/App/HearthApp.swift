import SwiftUI

@main
struct HearthApp: App {
    @StateObject private var store = ClubStore()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(store)
        }
    }
}
