import SwiftUI

struct RootView: View {
    @State private var entered = RootView.skipsSplash()

    var body: some View {
        Group {
            if entered {
                MainTabs()
            } else {
                SplashView {
                    withAnimation(.easeInOut(duration: 0.35)) {
                        entered = true
                    }
                }
            }
        }
    }

    private static func skipsSplash() -> Bool {
        ProcessInfo.processInfo.arguments.contains("-skip-splash")
    }
}

private struct MainTabs: View {
    var body: some View {
        TabView {
            NavigationStack {
                TablesHomeView()
            }
            .tabItem {
                Label {
                    Text("hearth.tab.tables")
                } icon: {
                    Image(systemName: "fork.knife")
                }
            }

            NavigationStack {
                MenuBrowserView()
            }
            .tabItem {
                Label {
                    Text("hearth.tab.menu")
                } icon: {
                    Image(systemName: "book")
                }
            }

            NavigationStack {
                YouView()
            }
            .tabItem {
                Label {
                    Text("hearth.tab.you")
                } icon: {
                    Image(systemName: "person")
                }
            }
        }
        .tint(HearthTokens.accent)
        .toolbarBackground(HearthTokens.background, for: .tabBar)
        .toolbarBackground(.visible, for: .tabBar)
    }
}
