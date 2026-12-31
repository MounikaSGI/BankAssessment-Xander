import Foundation

nonisolated struct MockAuthenticationRepository: AuthenticationRepository {
    static let validUsername = "testuser"
    static let validPassword = "Password123"

    func authenticate(username: String, password: String) throws {
        guard username == Self.validUsername, password == Self.validPassword else {
            throw AuthError.invalidCredentials
        }
    }
}
