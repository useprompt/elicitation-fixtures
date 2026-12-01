import Foundation

struct MealCategory: Identifiable, Hashable {
    var id: String { name }
    let name: String
}

struct CuisineArea: Identifiable, Hashable {
    var id: String { name }
    let name: String
    let country: String
}

struct PantryIngredient: Identifiable, Hashable {
    var id: String { name }
    let name: String
}

struct MealSummary: Identifiable, Hashable {
    let id: String
    let name: String
    let thumbnailURL: URL?
}
