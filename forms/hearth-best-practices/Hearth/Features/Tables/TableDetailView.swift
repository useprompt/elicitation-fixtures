import SwiftUI

struct TableDetailView: View {
    @EnvironmentObject private var store: ClubStore
    let table: SupperTable

    var body: some View {
        ScreenBackground {
            VStack(spacing: 0) {
                ScrollView {
                    VStack(alignment: .leading, spacing: HearthTokens.spaceLG) {
                        TableHeading(table: table)
                        HStack(spacing: HearthTokens.spaceSM) {
                            Text("hearth.table.host")
                                .font(HearthTokens.caption)
                                .foregroundStyle(HearthTokens.textSecondary)
                            Text(table.hostName)
                                .font(HearthTokens.body)
                                .foregroundStyle(HearthTokens.textPrimary)
                        }
                    }
                    .padding(.horizontal, HearthTokens.spaceLG)
                    .padding(.vertical, HearthTokens.spaceMD)
                }
                actions
                    .padding(.horizontal, HearthTokens.spaceLG)
                    .padding(.top, HearthTokens.spaceSM)
                    .padding(.bottom, HearthTokens.spaceMD)
                    .background(HearthTokens.backgroundLift)
            }
        }
        .navigationTitle(titleKey)
        .navigationBarTitleDisplayMode(.inline)
        .hearthNavigationChrome()
    }

    @ViewBuilder
    private var actions: some View {
        if table.isPast {
            PrimaryButton(titleKey: "hearth.table.feedback") {}
        } else if table.seatsOpen == 0 {
            PrimaryButton(titleKey: "hearth.table.waitlist") {}
        } else if store.seatRequests.contains(table.id) {
            PrimaryButton(titleKey: "hearth.table.requested") { store.toggleSeat(table.id) }
        } else {
            PrimaryButton(titleKey: "hearth.table.request") { store.toggleSeat(table.id) }
        }
    }

    private var titleKey: LocalizedStringKey {
        switch table.id {
        case .thursdayCitrus:
            "hearth.table.thursday.title"
        case .sundayLamb:
            "hearth.table.sunday.title"
        case .fridayGreens:
            "hearth.table.friday.title"
        }
    }
}
