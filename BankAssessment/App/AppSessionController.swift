import Combine
import Foundation

@MainActor
final class AppSessionController: ObservableObject {
    enum Phase: Equatable {
        case launching
        case loggedOut
        case loggedIn
    }

    @Published private(set) var phase: Phase = .launching
    let container: AppContainer
    @Published private(set) var homeViewModel: HomeViewModel

    init(container: AppContainer) {
        self.container = container
        self.homeViewModel = HomeViewModel(getAccountSummaryUseCase: container.getAccountSummaryUseCase)
    }

    func start() {
        if container.restoreSessionUseCase.execute() != nil {
            phase = .loggedIn
        } else {
            phase = .loggedOut
        }
    }

    func handleLoginSuccess() {
        homeViewModel = HomeViewModel(getAccountSummaryUseCase: container.getAccountSummaryUseCase)
        phase = .loggedIn
    }

    func logout() {
        container.logoutUseCase.execute()
        homeViewModel = HomeViewModel(getAccountSummaryUseCase: container.getAccountSummaryUseCase)
        phase = .loggedOut
    }
}
