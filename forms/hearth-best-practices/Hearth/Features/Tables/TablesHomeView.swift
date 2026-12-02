import SwiftUI

struct TablesHomeView: View {
    @EnvironmentObject private var store: ClubStore

    var body: some View {
        ScreenBackground {
            ScrollView {
                VStack(alignment: .leading, spacing: HearthTokens.spaceLG) {
                    Text("hearth.tables.subtitle")
                        .font(HearthTokens.body)
                        .foregroundStyle(HearthTokens.textSecondary)
                    if store.tables.isEmpty {
                        EmptyState(
                            titleKey: "hearth.tables.empty.title",
                            messageKey: "hearth.tables.empty.message"
                        )
                    } else {
                        LazyVStack(spacing: HearthTokens.separation) {
                            ForEach(store.tables) { table in
                                NavigationLink(value: table) {
                                    TableHeading(table: table)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
                .padding(.horizontal, HearthTokens.spaceLG)
                .padding(.bottom, HearthTokens.spaceXL)
            }
        }
        .navigationTitle("hearth.tables.title")
        .navigationBarTitleDisplayMode(.large)
        .hearthNavigationChrome()
        .navigationDestination(for: SupperTable.self) { table in
            TableDetailView(table: table)
        }
    }
}
