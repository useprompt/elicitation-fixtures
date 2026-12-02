import SwiftUI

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
