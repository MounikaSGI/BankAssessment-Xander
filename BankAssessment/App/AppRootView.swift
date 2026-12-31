import SwiftUI

struct AppRootView: View {
    @ObservedObject var session: AppSessionController

    var body: some View {
        Group {
            switch session.phase {
            case .launching:
                LaunchView()
                    .task {
                        session.start()
                    }
            case .loggedOut:
                LoginView(
                    viewModel: LoginViewModel(loginUseCase: session.container.loginUseCase),
                    onLoginSuccess: session.handleLoginSuccess
                )
            case .loggedIn:
                MainTabView(
                    homeViewModel: session.homeViewModel,
                    onLogout: session.logout
                )
            }
        }
        .animation(.easeInOut(duration: 0.25), value: session.phase)
    }
}
