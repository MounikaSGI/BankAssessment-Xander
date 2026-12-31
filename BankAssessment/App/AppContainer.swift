import Foundation

struct AppContainer {
    let loginUseCase: LoginUseCase
    let logoutUseCase: LogoutUseCase
    let restoreSessionUseCase: RestoreSessionUseCase
    let getAccountSummaryUseCase: GetAccountSummaryUseCase

    static func live() -> AppContainer {
        let sessionRepository = UserDefaultsSessionRepository()
        let authenticationRepository = MockAuthenticationRepository()
        let apiClient = URLSessionAPIClient()
        let customerRepository = RemoteCustomerRepository(apiClient: apiClient)
        let accountRepository = LocalAccountRepository()

        return AppContainer(
            loginUseCase: DefaultLoginUseCase(
                authenticationRepository: authenticationRepository,
                sessionRepository: sessionRepository
            ),
            logoutUseCase: DefaultLogoutUseCase(sessionRepository: sessionRepository),
            restoreSessionUseCase: DefaultRestoreSessionUseCase(sessionRepository: sessionRepository),
            getAccountSummaryUseCase: DefaultGetAccountSummaryUseCase(
                customerRepository: customerRepository,
                accountRepository: accountRepository
            )
        )
    }
}
