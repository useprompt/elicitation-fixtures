import SwiftUI

@main
struct HearthApp: App {
    @StateObject private var store: ClubStore

    init() {
        let configuration = NetworkConfiguration(
            environmentName: "public",
            mealListURL: URL(string: "https://www.themealdb.com/api/json/v1/1/list.php")!,
            mealFilterURL: URL(string: "https://www.themealdb.com/api/json/v1/1/filter.php")!
        )
        let catalog = MealCatalogClient(
            configuration: configuration,
            codec: SharedJSONCodec(),
            session: .shared
        )
        _store = StateObject(wrappedValue: ClubStore(catalog: catalog))
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(store)
        }
    }
}
