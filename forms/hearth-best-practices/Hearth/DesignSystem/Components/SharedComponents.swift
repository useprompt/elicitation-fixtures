import SwiftUI

struct ScreenBackground<Content: View>: View {
    @ViewBuilder var content: () -> Content

    var body: some View {
        ZStack {
            HearthTokens.background.ignoresSafeArea()
            content()
        }
    }
}

struct HearthNavigationChrome: ViewModifier {
    func body(content: Content) -> some View {
        content
            .toolbarBackground(HearthTokens.background, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
    }
}

extension View {
    func hearthNavigationChrome() -> some View {
        modifier(HearthNavigationChrome())
    }
}

struct SectionLabel: View {
    let titleKey: LocalizedStringKey

    var body: some View {
        Text(titleKey)
            .font(HearthTokens.section)
            .foregroundStyle(HearthTokens.textSecondary)
    }
}

struct EmptyState: View {
    let titleKey: LocalizedStringKey
    let messageKey: LocalizedStringKey

    var body: some View {
        VStack(alignment: .leading, spacing: HearthTokens.spaceSM) {
            Text(titleKey)
                .font(HearthTokens.title)
                .foregroundStyle(HearthTokens.textPrimary)
            Text(messageKey)
                .font(HearthTokens.body)
                .foregroundStyle(HearthTokens.textSecondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(HearthTokens.spaceMD)
        .background(HearthTokens.surface)
        .clipShape(RoundedRectangle(cornerRadius: HearthTokens.corner, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: HearthTokens.corner, style: .continuous)
                .stroke(HearthTokens.stroke, lineWidth: 1)
        )
    }
}

struct ChoiceChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(HearthTokens.caption)
                .foregroundStyle(isSelected ? HearthTokens.onAccent : HearthTokens.textPrimary)
                .lineLimit(1)
                .padding(.horizontal, HearthTokens.spaceSM)
                .padding(.vertical, HearthTokens.spaceXS)
                .background(isSelected ? HearthTokens.accent : HearthTokens.surface)
                .clipShape(Capsule())
                .overlay(
                    Capsule()
                        .stroke(isSelected ? HearthTokens.accent : HearthTokens.stroke, lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }
}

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

struct TableCard: View {
    let titleKey: LocalizedStringKey
    let whenKey: LocalizedStringKey
    let hostName: String
    let categoryName: String
    let seatsOpen: Int

    var body: some View {
        VStack(alignment: .leading, spacing: HearthTokens.separation) {
            HStack(alignment: .firstTextBaseline) {
                Text(whenKey)
                    .font(HearthTokens.caption)
                    .foregroundStyle(HearthTokens.accent)
                Spacer(minLength: HearthTokens.spaceSM)
                SeatPill(seatsOpen: seatsOpen)
            }
            Text(titleKey)
                .font(HearthTokens.title)
                .foregroundStyle(HearthTokens.textPrimary)
            Text(hostName)
                .font(HearthTokens.body)
                .foregroundStyle(HearthTokens.textSecondary)
            Text(categoryName)
                .font(HearthTokens.caption)
                .foregroundStyle(HearthTokens.textPrimary)
                .padding(.horizontal, HearthTokens.spaceSM)
                .padding(.vertical, HearthTokens.spaceXS)
                .background(HearthTokens.accentSoft)
                .clipShape(Capsule())
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(HearthTokens.spaceMD)
        .background(HearthTokens.surface)
        .clipShape(RoundedRectangle(cornerRadius: HearthTokens.corner, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: HearthTokens.corner, style: .continuous)
                .stroke(HearthTokens.stroke, lineWidth: 1)
        )
    }
}

struct TableHeading: View {
    let table: SupperTable

    var body: some View {
        switch table.id {
        case .thursdayCitrus:
            TableCard(
                titleKey: "hearth.table.thursday.title",
                whenKey: "hearth.table.thursday.when",
                hostName: table.hostName,
                categoryName: table.categoryName,
                seatsOpen: table.seatsOpen
            )
        case .sundayLamb:
            TableCard(
                titleKey: "hearth.table.sunday.title",
                whenKey: "hearth.table.sunday.when",
                hostName: table.hostName,
                categoryName: table.categoryName,
                seatsOpen: table.seatsOpen
            )
        case .fridayGreens:
            TableCard(
                titleKey: "hearth.table.friday.title",
                whenKey: "hearth.table.friday.when",
                hostName: table.hostName,
                categoryName: table.categoryName,
                seatsOpen: table.seatsOpen
            )
        }
    }
}

struct MealRow: View {
    let meal: MealSummary

    var body: some View {
        HStack(spacing: HearthTokens.separation) {
            AsyncImage(url: meal.thumbnailURL) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                default:
                    HearthTokens.backgroundLift
                }
            }
            .frame(width: HearthTokens.thumb, height: HearthTokens.thumb)
            .clipShape(RoundedRectangle(cornerRadius: HearthTokens.cornerSmall, style: .continuous))

            VStack(alignment: .leading, spacing: HearthTokens.spaceXS) {
                Text(meal.name)
                    .font(HearthTokens.bodyStrong)
                    .foregroundStyle(HearthTokens.textPrimary)
                    .lineLimit(2)
                Text(meal.id)
                    .font(HearthTokens.caption)
                    .foregroundStyle(HearthTokens.textSecondary)
            }
            Spacer(minLength: 0)
        }
        .padding(HearthTokens.spaceSM)
        .background(HearthTokens.surface)
        .clipShape(RoundedRectangle(cornerRadius: HearthTokens.corner, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: HearthTokens.corner, style: .continuous)
                .stroke(HearthTokens.stroke, lineWidth: 1)
        )
    }
}

struct MemberAvatar: View {
    let name: String

    var body: some View {
        Text(initials)
            .font(HearthTokens.title)
            .foregroundStyle(HearthTokens.onAccent)
            .frame(width: HearthTokens.avatar, height: HearthTokens.avatar)
            .background(HearthTokens.accent)
            .clipShape(Circle())
            .accessibilityLabel("hearth.profile.photo")
    }

    private var initials: String {
        name.split(separator: " ").prefix(2).compactMap(\.first).map(String.init).joined()
    }
}

struct ProfileFact: View {
    let labelKey: LocalizedStringKey
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: HearthTokens.spaceXS) {
            Text(labelKey)
                .font(HearthTokens.caption)
                .foregroundStyle(HearthTokens.textSecondary)
            Text(value)
                .font(HearthTokens.body)
                .foregroundStyle(HearthTokens.textPrimary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(HearthTokens.spaceMD)
        .background(HearthTokens.surface)
        .clipShape(RoundedRectangle(cornerRadius: HearthTokens.corner, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: HearthTokens.corner, style: .continuous)
                .stroke(HearthTokens.stroke, lineWidth: 1)
        )
    }
}

struct SettingsRow: View {
    let titleKey: LocalizedStringKey
    let systemImage: String

    var body: some View {
        HStack(spacing: HearthTokens.spaceSM) {
            Image(systemName: systemImage)
                .font(HearthTokens.body)
                .foregroundStyle(HearthTokens.accent)
                .frame(width: HearthTokens.spaceLG)
            Text(titleKey)
                .font(HearthTokens.body)
                .foregroundStyle(HearthTokens.textPrimary)
            Spacer(minLength: HearthTokens.spaceSM)
            Image(systemName: "chevron.right")
                .font(HearthTokens.caption)
                .foregroundStyle(HearthTokens.textSecondary)
        }
        .padding(HearthTokens.spaceMD)
        .background(HearthTokens.surface)
        .clipShape(RoundedRectangle(cornerRadius: HearthTokens.corner, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: HearthTokens.corner, style: .continuous)
                .stroke(HearthTokens.stroke, lineWidth: 1)
        )
    }
}
