import Foundation
import Testing
@testable import Practice

struct LoginUseCaseTests {
    @Test func validCredentialsSucceedAndPersistUsername() throws {
        let session = InMemorySessionRepository()
        let useCase = DefaultLoginUseCase(
            authenticationRepository: MockAuthenticationRepository(),
            sessionRepository: session
        )

        try useCase.execute(username: "testuser", password: "Password123")

        #expect(session.currentUsername == "testuser")
    }

    @Test func invalidCredentialsReturnSuitableError() {
        let session = InMemorySessionRepository()
        let useCase = DefaultLoginUseCase(
            authenticationRepository: MockAuthenticationRepository(),
            sessionRepository: session
        )

        #expect(throws: AuthError.invalidCredentials) {
            try useCase.execute(username: "testuser", password: "wrong-password")
        }
        #expect(session.currentUsername == nil)
    }

    @Test func emptyUsernameReturnsValidationError() {
        let useCase = DefaultLoginUseCase(
            authenticationRepository: MockAuthenticationRepository(),
            sessionRepository: InMemorySessionRepository()
        )

        #expect(throws: AuthError.emptyUsername) {
            try useCase.execute(username: "   ", password: "Password123")
        }
    }

    @Test func emptyPasswordReturnsValidationError() {
        let useCase = DefaultLoginUseCase(
            authenticationRepository: MockAuthenticationRepository(),
            sessionRepository: InMemorySessionRepository()
        )

        #expect(throws: AuthError.emptyPassword) {
            try useCase.execute(username: "testuser", password: "")
        }
    }
}
