import SwiftUI

struct FeedbackSheet: View {
    let table: SupperTable
    let close: () -> Void

    var body: some View {
        NavigationStack {
            FormScaffold(
                primaryTitleKey: "hearth.feedback.send",
                secondaryTitleKey: "hearth.feedback.close",
                primaryAction: close,
                secondaryAction: close
            ) {
                TableHeading(table: table)
                Text("hearth.feedback.body")
                    .font(HearthTokens.body)
                    .foregroundStyle(HearthTokens.textSecondary)
            }
            .navigationTitle("hearth.feedback.title")
            .navigationBarTitleDisplayMode(.inline)
            .hearthNavigationChrome()
        }
    }
}
