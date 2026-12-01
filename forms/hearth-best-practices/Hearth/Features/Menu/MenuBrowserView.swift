import SwiftUI

struct MenuBrowserView: View {
    @EnvironmentObject private var store: ClubStore

    var body: some View {
        ScreenBackground {
            ScrollView {
                VStack(alignment: .leading, spacing: HearthTokens.spaceLG) {
                    Text("hearth.menu.subtitle")
                        .font(HearthTokens.body)
                        .foregroundStyle(HearthTokens.textSecondary)
                    TextEntry(
                        titleKey: "hearth.menu.search.label",
                        placeholderKey: "hearth.menu.search.placeholder",
                        text: $store.menuQuery
                    )
                    if store.menuFailed {
                        ErrorBanner(messageKey: "hearth.catalog.error.unavailable")
                        SecondaryButton(titleKey: "hearth.menu.retry") {
                            store.retryMenu()
                        }
                    }
                    if store.isLoadingMenu {
                        ProgressView()
                            .tint(HearthTokens.accent)
                        Text("hearth.menu.loading")
                            .font(HearthTokens.caption)
                            .foregroundStyle(HearthTokens.textSecondary)
                    }
                    SectionLabel(titleKey: "hearth.menu.areas")
                    chipScroll(store.areas) { area in
                        ChoiceChip(title: area.name, isSelected: store.selectedArea == area) {
                            store.select(area: area)
                        }
                    }
                    if let area = store.selectedArea {
                        Text(area.country)
                            .font(HearthTokens.caption)
                            .foregroundStyle(HearthTokens.textSecondary)
                    }
                    SectionLabel(titleKey: "hearth.menu.categories")
                    chipScroll(store.categories) { category in
                        ChoiceChip(
                            title: category.name,
                            isSelected: store.selectedCategory == category
                        ) {
                            store.select(category: category)
                        }
                    }
                    SectionLabel(titleKey: "hearth.menu.ingredients")
                    chipScroll(store.pantryPreview) { ingredient in
                        ChoiceChip(
                            title: ingredient.name,
                            isSelected: store.selectedIngredients.contains(ingredient.name)
                        ) {
                            store.toggleIngredient(ingredient.name)
                        }
                    }
                    SectionLabel(titleKey: "hearth.menu.dishes")
                    if store.visibleMeals.isEmpty && !store.isLoadingMenu {
                        EmptyState(
                            titleKey: "hearth.menu.empty.title",
                            messageKey: "hearth.menu.empty.message"
                        )
                    } else {
                        LazyVStack(spacing: HearthTokens.separation) {
                            ForEach(store.visibleMeals) { meal in
                                MealRow(meal: meal)
                            }
                        }
                    }
                }
                .padding(.horizontal, HearthTokens.spaceLG)
                .padding(.bottom, HearthTokens.spaceXL)
            }
            .refreshable {
                await store.loadCatalog(force: true)
            }
        }
        .navigationTitle("hearth.menu.title")
        .navigationBarTitleDisplayMode(.large)
        .hearthNavigationChrome()
        .task {
            await store.loadCatalog()
        }
    }

    private func chipScroll<Item: Identifiable, Row: View>(
        _ items: [Item],
        @ViewBuilder row: @escaping (Item) -> Row
    ) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: HearthTokens.spaceSM) {
                ForEach(items) { item in
                    row(item)
                }
            }
        }
    }
}
