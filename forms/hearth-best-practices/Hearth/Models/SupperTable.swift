import Foundation

enum SupperID: Hashable {
    case thursdayCitrus
    case sundayLamb
    case fridayGreens
}

struct SupperTable: Identifiable, Hashable {
    let id: SupperID
    let hostName: String
    let categoryName: String
    let seatsOpen: Int
    let isPast: Bool
}

extension SupperTable {
    static let board: [SupperTable] = [
        SupperTable(
            id: .thursdayCitrus,
            hostName: "Mara Ellison",
            categoryName: "Seafood",
            seatsOpen: 2,
            isPast: false
        ),
        SupperTable(
            id: .sundayLamb,
            hostName: "Ivo March",
            categoryName: "Lamb",
            seatsOpen: 0,
            isPast: false
        ),
        SupperTable(
            id: .fridayGreens,
            hostName: "Mara Ellison",
            categoryName: "Vegetarian",
            seatsOpen: 0,
            isPast: true
        ),
    ]
}
