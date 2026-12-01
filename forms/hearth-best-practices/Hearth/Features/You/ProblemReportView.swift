import SwiftUI

struct ProblemReportView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        FormScaffold(
            primaryTitleKey: "hearth.problem.report",
            secondaryTitleKey: "hearth.problem.close",
            primaryAction: { dismiss() },
            secondaryAction: { dismiss() }
        ) {
            Text("hearth.problem.body")
                .font(HearthTokens.body)
                .foregroundStyle(HearthTokens.textSecondary)
        }
        .navigationTitle("hearth.problem.title")
        .navigationBarTitleDisplayMode(.inline)
        .hearthNavigationChrome()
    }
}
