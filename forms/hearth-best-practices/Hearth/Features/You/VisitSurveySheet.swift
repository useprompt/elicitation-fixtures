import SwiftUI

struct VisitSurveySheet: View {
    let close: () -> Void

    var body: some View {
        NavigationStack {
            FormScaffold(
                primaryTitleKey: "hearth.survey.submit",
                secondaryTitleKey: "hearth.survey.close",
                primaryAction: close,
                secondaryAction: close
            ) {
                Text("hearth.survey.body")
                    .font(HearthTokens.body)
                    .foregroundStyle(HearthTokens.textSecondary)
            }
            .navigationTitle("hearth.survey.title")
            .navigationBarTitleDisplayMode(.inline)
            .hearthNavigationChrome()
        }
    }
}
