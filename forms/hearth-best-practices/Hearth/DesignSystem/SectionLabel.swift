import SwiftUI

struct SectionLabel: View {
    let titleKey: LocalizedStringKey

    var body: some View {
        Text(titleKey)
            .font(HearthTokens.section)
            .foregroundStyle(HearthTokens.textSecondary)
    }
}
