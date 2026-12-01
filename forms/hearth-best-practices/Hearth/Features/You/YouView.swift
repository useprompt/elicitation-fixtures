import SwiftUI

struct YouView: View {
    @EnvironmentObject private var store: ClubStore
    @State private var showSurvey = false

    var body: some View {
        ScreenBackground {
            ScrollView {
                VStack(alignment: .leading, spacing: HearthTokens.spaceLG) {
                    Text("hearth.you.subtitle")
                        .font(HearthTokens.body)
                        .foregroundStyle(HearthTokens.textSecondary)
                    HStack(spacing: HearthTokens.separation) {
                        MemberAvatar(name: store.member.name)
                        VStack(alignment: .leading, spacing: HearthTokens.spaceXS) {
                            Text(store.member.name)
                                .font(HearthTokens.title)
                                .foregroundStyle(HearthTokens.textPrimary)
                            Text(store.member.email)
                                .font(HearthTokens.caption)
                                .foregroundStyle(HearthTokens.textSecondary)
                        }
                    }
                    SecureEntry(
                        titleKey: "hearth.you.door.label",
                        placeholderKey: "hearth.you.door.placeholder",
                        text: $store.doorCode
                    )
                    VStack(spacing: HearthTokens.spaceSM) {
                        NavigationLink {
                            ProfileEditView()
                        } label: {
                            SettingsRow(titleKey: "hearth.you.edit", systemImage: "person")
                        }
                        .buttonStyle(.plain)
                        NavigationLink {
                            ClubDeskView()
                        } label: {
                            SettingsRow(titleKey: "hearth.you.desk", systemImage: "envelope")
                        }
                        .buttonStyle(.plain)
                        NavigationLink {
                            ProblemReportView()
                        } label: {
                            SettingsRow(titleKey: "hearth.you.problem", systemImage: "ladybug")
                        }
                        .buttonStyle(.plain)
                        Button {
                            showSurvey = true
                        } label: {
                            SettingsRow(titleKey: "hearth.you.survey", systemImage: "text.bubble")
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, HearthTokens.spaceLG)
                .padding(.bottom, HearthTokens.spaceXL)
            }
        }
        .navigationTitle("hearth.you.title")
        .navigationBarTitleDisplayMode(.large)
        .hearthNavigationChrome()
        .sheet(isPresented: $showSurvey) {
            VisitSurveySheet { showSurvey = false }
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
        }
    }
}
