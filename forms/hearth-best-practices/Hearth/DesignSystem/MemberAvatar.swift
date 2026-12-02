import SwiftUI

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
