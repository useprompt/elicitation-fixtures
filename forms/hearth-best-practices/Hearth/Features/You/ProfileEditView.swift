import SwiftUI

struct ProfileEditView: View {
    @EnvironmentObject private var store: ClubStore
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        FormScaffold(
            primaryTitleKey: "hearth.profile.save",
            secondaryTitleKey: "hearth.profile.close",
            primaryAction: { dismiss() },
            secondaryAction: { dismiss() }
        ) {
            VStack(alignment: .leading, spacing: HearthTokens.spaceSM) {
                Text("hearth.profile.photo")
                    .font(HearthTokens.caption)
                    .foregroundStyle(HearthTokens.textSecondary)
                MemberAvatar(name: store.member.name)
            }
            ProfileFact(labelKey: "hearth.profile.name", value: store.member.name)
            ProfileFact(labelKey: "hearth.profile.email", value: store.member.email)
            ProfileFact(labelKey: "hearth.profile.phone", value: store.member.phone)
        }
        .navigationTitle("hearth.profile.title")
        .navigationBarTitleDisplayMode(.inline)
        .hearthNavigationChrome()
    }
}
