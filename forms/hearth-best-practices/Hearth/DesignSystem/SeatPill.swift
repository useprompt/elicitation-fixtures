import SwiftUI

struct SeatPill: View {
    let seatsOpen: Int

    var body: some View {
        HStack(spacing: HearthTokens.spaceXS) {
            if seatsOpen == 0 {
                Text("hearth.table.seats.full")
            } else {
                Text("hearth.table.seats.open")
                Text("\(seatsOpen)")
            }
        }
        .font(HearthTokens.caption)
        .foregroundStyle(seatsOpen == 0 ? HearthTokens.danger : HearthTokens.herb)
        .padding(.horizontal, HearthTokens.spaceSM)
        .padding(.vertical, HearthTokens.spaceXS)
        .background(seatsOpen == 0 ? HearthTokens.dangerSoft : HearthTokens.accentSoft)
        .clipShape(Capsule())
    }
}
