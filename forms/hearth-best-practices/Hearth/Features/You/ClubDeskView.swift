import SwiftUI

struct ClubDeskView: View {
    @EnvironmentObject private var store: ClubStore
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        FormScaffold(
            primaryTitleKey: "hearth.desk.send",
            secondaryTitleKey: "hearth.desk.close",
            primaryAction: { dismiss() },
            secondaryAction: { dismiss() }
        ) {
            Text("hearth.desk.body")
                .font(HearthTokens.body)
                .foregroundStyle(HearthTokens.textSecondary)
            if let next = store.tables.first(where: { !$0.isPast }) {
                SectionLabel(titleKey: "hearth.desk.next")
                TableHeading(table: next)
            }
        }
        .navigationTitle("hearth.desk.title")
        .navigationBarTitleDisplayMode(.inline)
        .hearthNavigationChrome()
    }
}
