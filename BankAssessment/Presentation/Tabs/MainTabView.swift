import SwiftUI

struct MainTabView: View {
    @ObservedObject var homeViewModel: HomeViewModel
    let onLogout: () -> Void

    var body: some View {
        TabView {
            HomeView(viewModel: homeViewModel)
                .tabItem {
                    Label("Home", systemImage: "house")
                }

            PaymentsView()
                .tabItem {
                    Label("Payments", systemImage: "arrow.left.arrow.right")
                }

            CardsView()
                .tabItem {
                    Label("Cards", systemImage: "creditcard")
                }

            ProfileView(
                customer: homeViewModel.customer,
                isLoading: homeViewModel.state == .loading || homeViewModel.state == .idle,
                onRetry: {
                    Task {
                        await homeViewModel.refresh()
                    }
                },
                onLogout: onLogout
            )
            .tabItem {
                Label("Profile", systemImage: "person")
            }
        }
        .task {
            await homeViewModel.loadIfNeeded()
        }
    }
}
