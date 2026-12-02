import SwiftUI

struct MenuBrowserView: View {
    var body: some View {
        ScreenBackground {
            VStack(alignment: .leading, spacing: HearthTokens.spaceLG) {
                Text("hearth.menu.subtitle")
                    .font(HearthTokens.body)
                    .foregroundStyle(HearthTokens.textSecondary)
                Button {} label: {
                    SettingsRow(titleKey: "hearth.menu.open", systemImage: "book")
                }
                .buttonStyle(.plain)
                Spacer()
            }
            .padding(HearthTokens.spaceLG)
        }
        .navigationTitle("hearth.menu.title")
        .navigationBarTitleDisplayMode(.large)
        .hearthNavigationChrome()
    }
}
