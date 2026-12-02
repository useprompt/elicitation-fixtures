import SwiftUI

struct TableHeading: View {
    let table: SupperTable

    var body: some View {
        switch table.id {
        case .thursdayCitrus:
            TableCard(
                titleKey: "hearth.table.thursday.title",
                whenKey: "hearth.table.thursday.when",
                hostName: table.hostName,
                categoryName: table.categoryName,
                seatsOpen: table.seatsOpen
            )
        case .sundayLamb:
            TableCard(
                titleKey: "hearth.table.sunday.title",
                whenKey: "hearth.table.sunday.when",
                hostName: table.hostName,
                categoryName: table.categoryName,
                seatsOpen: table.seatsOpen
            )
        case .fridayGreens:
            TableCard(
                titleKey: "hearth.table.friday.title",
                whenKey: "hearth.table.friday.when",
                hostName: table.hostName,
                categoryName: table.categoryName,
                seatsOpen: table.seatsOpen
            )
        }
    }
}
