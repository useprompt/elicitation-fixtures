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
