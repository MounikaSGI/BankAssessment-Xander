import Foundation
import Observation

@Observable
final class LoginViewModel {
    var username = ""
    var password = ""
    private(set) var errorMessage: String?
    private(set) var isSubmitting = false

    private let loginUseCase: LoginUseCase

    init(loginUseCase: LoginUseCase) {
        self.loginUseCase = loginUseCase
    }

    @discardableResult
    func login() -> Bool {
        errorMessage = nil
        isSubmitting = true
        defer { isSubmitting = false }

        do {
            try loginUseCase.execute(username: username, password: password)
            password = ""
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }
}
