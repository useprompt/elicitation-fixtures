import Foundation

protocol MealCatalogProviding {
    func categories() async throws -> [MealCategory]
    func areas() async throws -> [CuisineArea]
    func ingredients() async throws -> [PantryIngredient]
    func meals(category: String) async throws -> [MealSummary]
    func meals(area: String) async throws -> [MealSummary]
    func meals(ingredient: String) async throws -> [MealSummary]
}

enum MealCatalogError: LocalizedError {
    case unavailable

    var errorDescription: String? {
        String(localized: "hearth.catalog.error.unavailable")
    }
}

struct MealCatalogClient: MealCatalogProviding {
    let configuration: NetworkConfiguration
    let codec: SharedJSONCodec
    let session: URLSession

    func categories() async throws -> [MealCategory] {
        let rows: [CategoryDTO] = try await load(
            base: configuration.mealListURL,
            name: "c",
            value: "list"
        )
        return rows.map { MealCategory(name: $0.strCategory) }
    }

    func areas() async throws -> [CuisineArea] {
        let rows: [AreaDTO] = try await load(
            base: configuration.mealListURL,
            name: "a",
            value: "list"
        )
        return rows.map { CuisineArea(name: $0.strArea, country: $0.strCountry ?? $0.strArea) }
    }

    func ingredients() async throws -> [PantryIngredient] {
        let rows: [IngredientDTO] = try await load(
            base: configuration.mealListURL,
            name: "i",
            value: "list"
        )
        return rows.map { PantryIngredient(name: $0.strIngredient) }
    }

    func meals(category: String) async throws -> [MealSummary] {
        try await meals(base: configuration.mealFilterURL, name: "c", value: category)
    }

    func meals(area: String) async throws -> [MealSummary] {
        try await meals(base: configuration.mealFilterURL, name: "a", value: area)
    }

    func meals(ingredient: String) async throws -> [MealSummary] {
        try await meals(base: configuration.mealFilterURL, name: "i", value: ingredient)
    }

    private func meals(base: URL, name: String, value: String) async throws -> [MealSummary] {
        let rows: [MealDTO] = try await load(base: base, name: name, value: value)
        return rows.map { row in
            MealSummary(
                id: row.idMeal,
                name: row.strMeal,
                thumbnailURL: row.strMealThumb.flatMap(URL.init(string:))
            )
        }
    }

    private func load<Item: Decodable>(base: URL, name: String, value: String) async throws -> [Item] {
        guard var components = URLComponents(url: base, resolvingAgainstBaseURL: false) else {
            throw MealCatalogError.unavailable
        }
        components.queryItems = [URLQueryItem(name: name, value: value)]
        guard let url = components.url else {
            throw MealCatalogError.unavailable
        }
        var request = URLRequest(url: url)
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue(configuration.environmentName, forHTTPHeaderField: "X-Hearth-Environment")
        let (data, response) = try await session.data(for: request)
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw MealCatalogError.unavailable
        }
        let envelope = try codec.decoder.decode(Envelope<Item>.self, from: data)
        return envelope.meals ?? []
    }
}

private struct Envelope<Item: Decodable>: Decodable {
    let meals: [Item]?
}

private struct CategoryDTO: Decodable {
    let strCategory: String
}

private struct AreaDTO: Decodable {
    let strArea: String
    let strCountry: String?
}

private struct IngredientDTO: Decodable {
    let strIngredient: String
}

private struct MealDTO: Decodable {
    let idMeal: String
    let strMeal: String
    let strMealThumb: String?
}
