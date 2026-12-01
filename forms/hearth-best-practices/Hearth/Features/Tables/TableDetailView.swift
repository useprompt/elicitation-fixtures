import SwiftUI

struct TableDetailView: View {
    @EnvironmentObject private var store: ClubStore
    let table: SupperTable

    @State private var dishes: [MealSummary] = []
    @State private var isLoadingDishes = false
    @State private var dishesFailed = false
    @State private var showWaitlist = false
    @State private var showFeedback = false
    @State private var showSurvey = false

    var body: some View {
        ScreenBackground {
            VStack(spacing: 0) {
                ScrollView {
                    VStack(alignment: .leading, spacing: HearthTokens.spaceLG) {
                        TableHeading(table: table)
                        HStack(spacing: HearthTokens.spaceSM) {
                            Text("hearth.table.host")
                                .font(HearthTokens.caption)
                                .foregroundStyle(HearthTokens.textSecondary)
                            Text(table.hostName)
                                .font(HearthTokens.body)
                                .foregroundStyle(HearthTokens.textPrimary)
                        }
                        SectionLabel(titleKey: "hearth.table.section.dishes")
                        Text(table.categoryName)
                            .font(HearthTokens.bodyStrong)
                            .foregroundStyle(HearthTokens.textPrimary)
                        if dishesFailed {
                            ErrorBanner(messageKey: "hearth.catalog.error.unavailable")
                        } else if isLoadingDishes {
                            ProgressView()
                                .tint(HearthTokens.accent)
                        } else if dishes.isEmpty {
                            EmptyState(
                                titleKey: "hearth.table.dishes.empty.title",
                                messageKey: "hearth.table.dishes.empty.message"
                            )
                        } else {
                            LazyVStack(spacing: HearthTokens.separation) {
                                ForEach(dishes) { meal in
                                    MealRow(meal: meal)
                                }
                            }
                        }
                    }
                    .padding(.horizontal, HearthTokens.spaceLG)
                    .padding(.vertical, HearthTokens.spaceMD)
                }
                actions
                    .padding(.horizontal, HearthTokens.spaceLG)
                    .padding(.top, HearthTokens.spaceSM)
                    .padding(.bottom, HearthTokens.spaceMD)
                    .background(HearthTokens.backgroundLift)
            }
        }
        .navigationTitle(titleKey)
        .navigationBarTitleDisplayMode(.inline)
        .hearthNavigationChrome()
        .task(id: table.id) {
            await loadDishes()
        }
        .sheet(isPresented: $showWaitlist) {
            WaitlistSheet(table: table) { showWaitlist = false }
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
        }
        .sheet(isPresented: $showFeedback) {
            FeedbackSheet(table: table) { showFeedback = false }
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
        }
        .sheet(isPresented: $showSurvey) {
            VisitSurveySheet { showSurvey = false }
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
        }
    }

    @ViewBuilder
    private var actions: some View {
        if table.isPast {
            VStack(spacing: HearthTokens.spaceSM) {
                PrimaryButton(titleKey: "hearth.table.feedback") { showFeedback = true }
                SecondaryButton(titleKey: "hearth.table.survey") { showSurvey = true }
            }
        } else if table.seatsOpen == 0 {
            PrimaryButton(titleKey: "hearth.table.waitlist") { showWaitlist = true }
        } else if store.seatRequests.contains(table.id) {
            PrimaryButton(titleKey: "hearth.table.requested") { store.toggleSeat(table.id) }
        } else {
            PrimaryButton(titleKey: "hearth.table.request") { store.toggleSeat(table.id) }
        }
    }

    private var titleKey: LocalizedStringKey {
        switch table.id {
        case .thursdayCitrus:
            "hearth.table.thursday.title"
        case .sundayLamb:
            "hearth.table.sunday.title"
        case .fridayGreens:
            "hearth.table.friday.title"
        }
    }

    private func loadDishes() async {
        isLoadingDishes = true
        dishesFailed = false
        do {
            dishes = try await store.meals(category: table.categoryName)
            isLoadingDishes = false
        } catch is CancellationError {
            return
        } catch {
            dishesFailed = true
            isLoadingDishes = false
        }
    }
}
