import SwiftUI

@MainActor
final class ClubStore: ObservableObject {
    @Published private(set) var tables: [SupperTable]
    @Published var doorCode = ""
    @Published var seatRequests: Set<SupperID> = []

    let member = Member(
        name: "Mara Ellison",
        email: "mara@hearth.club",
        phone: "+1 415 555 0148"
    )

    init() {
        tables = SupperTable.board
    }

    func toggleSeat(_ id: SupperID) {
        if seatRequests.contains(id) {
            seatRequests.remove(id)
        } else {
            seatRequests.insert(id)
            AccessibilityNotification.Announcement(String(localized: "hearth.table.requested")).post()
        }
    }
}
