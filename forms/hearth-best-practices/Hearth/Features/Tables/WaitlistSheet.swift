import SwiftUI

struct WaitlistSheet: View {
    let table: SupperTable
    let close: () -> Void

    var body: some View {
        NavigationStack {
            FormScaffold(
                primaryTitleKey: "hearth.waitlist.join",
                secondaryTitleKey: "hearth.waitlist.close",
                primaryAction: close,
                secondaryAction: close
            ) {
                TableHeading(table: table)
                Text("hearth.waitlist.body")
                    .font(HearthTokens.body)
                    .foregroundStyle(HearthTokens.textSecondary)
            }
            .navigationTitle("hearth.waitlist.title")
            .navigationBarTitleDisplayMode(.inline)
            .hearthNavigationChrome()
        }
    }
}
