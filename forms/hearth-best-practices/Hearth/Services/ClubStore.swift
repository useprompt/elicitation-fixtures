import SwiftUI

@MainActor
final class ClubStore: ObservableObject {
    @Published private(set) var tables: [SupperTable]
    @Published private(set) var categories: [MealCategory] = []
    @Published private(set) var areas: [CuisineArea] = []
    @Published private(set) var ingredients: [PantryIngredient] = []
    @Published private(set) var meals: [MealSummary] = []
    @Published private(set) var isLoadingMenu = false
    @Published private(set) var menuFailed = false
    @Published var selectedCategory: MealCategory?
    @Published var selectedArea: CuisineArea?
    @Published var selectedIngredients: Set<String> = []
    @Published var menuQuery = ""
    @Published var doorCode = ""
    @Published var seatRequests: Set<SupperID> = []

    let member = Member(
        name: "Mara Ellison",
        email: "mara@hearth.club",
        phone: "+1 415 555 0148"
    )

    private let catalog: any MealCatalogProviding
    private var didLoadCatalog = false
    private var selectionTask: Task<Void, Never>?

    init(catalog: any MealCatalogProviding) {
        self.catalog = catalog
        tables = SupperTable.board
    }

    var visibleMeals: [MealSummary] {
        let query = menuQuery.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else { return meals }
        return meals.filter { $0.name.localizedCaseInsensitiveContains(query) }
    }

    var pantryPreview: [PantryIngredient] {
        Array(ingredients.prefix(18))
    }

    func loadCatalog(force: Bool = false) async {
        if didLoadCatalog && !force { return }
        isLoadingMenu = true
        menuFailed = false
        do {
            let loadedCategories = try await catalog.categories()
            let loadedAreas = try await catalog.areas()
            let loadedIngredients = try await catalog.ingredients()
            if Task.isCancelled { return }
            categories = loadedCategories.sorted { $0.name < $1.name }
            areas = loadedAreas.sorted { $0.name < $1.name }
            ingredients = loadedIngredients.sorted { $0.name < $1.name }
            didLoadCatalog = true
            isLoadingMenu = false
            AccessibilityNotification.Announcement(String(localized: "hearth.catalog.loaded")).post()
        } catch is CancellationError {
            return
        } catch {
            if Task.isCancelled { return }
            menuFailed = true
            isLoadingMenu = false
            AccessibilityNotification.Announcement(String(localized: "hearth.catalog.error.unavailable")).post()
        }
    }

    func select(category: MealCategory) {
        if selectedCategory == category {
            clearMenuSelection()
            return
        }
        selectedCategory = category
        selectedArea = nil
        selectedIngredients = []
        let name = category.name
        runSelection {
            try await self.catalog.meals(category: name)
        }
    }

    func select(area: CuisineArea) {
        if selectedArea == area {
            clearMenuSelection()
            return
        }
        selectedArea = area
        selectedCategory = nil
        selectedIngredients = []
        let name = area.name
        runSelection {
            try await self.catalog.meals(area: name)
        }
    }

    func toggleIngredient(_ name: String) {
        selectedCategory = nil
        selectedArea = nil
        if selectedIngredients.contains(name) {
            selectedIngredients.remove(name)
        } else {
            selectedIngredients.insert(name)
        }
        let names = selectedIngredients.sorted()
        if names.isEmpty {
            clearMenuSelection()
            return
        }
        runSelection {
            try await self.meals(for: names)
        }
    }

    func retryMenu() {
        if categories.isEmpty {
            Task { await loadCatalog(force: true) }
            return
        }
        if let category = selectedCategory {
            let name = category.name
            runSelection { try await self.catalog.meals(category: name) }
        } else if let area = selectedArea {
            let name = area.name
            runSelection { try await self.catalog.meals(area: name) }
        } else if !selectedIngredients.isEmpty {
            let names = selectedIngredients.sorted()
            runSelection { try await self.meals(for: names) }
        }
    }

    func meals(category: String) async throws -> [MealSummary] {
        try await catalog.meals(category: category)
    }

    func toggleSeat(_ id: SupperID) {
        if seatRequests.contains(id) {
            seatRequests.remove(id)
        } else {
            seatRequests.insert(id)
        }
    }

    private func meals(for names: [String]) async throws -> [MealSummary] {
        var seen = Set<String>()
        var merged: [MealSummary] = []
        for name in names {
            let batch = try await catalog.meals(ingredient: name)
            for meal in batch where seen.insert(meal.id).inserted {
                merged.append(meal)
            }
        }
        return merged
    }

    private func clearMenuSelection() {
        selectionTask?.cancel()
        selectedCategory = nil
        selectedArea = nil
        selectedIngredients = []
        meals = []
        menuFailed = false
        isLoadingMenu = false
    }

    private func runSelection(_ work: @escaping @MainActor () async throws -> [MealSummary]) {
        selectionTask?.cancel()
        isLoadingMenu = true
        menuFailed = false
        selectionTask = Task {
            do {
                let loaded = try await work()
                if Task.isCancelled { return }
                meals = loaded
                isLoadingMenu = false
            } catch is CancellationError {
                return
            } catch {
                if Task.isCancelled { return }
                menuFailed = true
                isLoadingMenu = false
                AccessibilityNotification.Announcement(String(localized: "hearth.catalog.error.unavailable")).post()
            }
        }
    }
}
