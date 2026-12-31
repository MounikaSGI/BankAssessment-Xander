import Foundation

protocol LoginUseCase: Sendable {
    func execute(username: String, password: String) throws
}

struct DefaultLoginUseCase: LoginUseCase {
    private let authenticationRepository: AuthenticationRepository
    private let sessionRepository: SessionRepository

    init(
        authenticationRepository: AuthenticationRepository,
        sessionRepository: SessionRepository
    ) {
        self.authenticationRepository = authenticationRepository
        self.sessionRepository = sessionRepository
    }

    func execute(username: String, password: String) throws {
        let trimmedUsername = username.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmedUsername.isEmpty else {
            throw AuthError.emptyUsername
        }

        guard !password.isEmpty else {
            throw AuthError.emptyPassword
        }

        try authenticationRepository.authenticate(
            username: trimmedUsername,
            password: password
        )
        sessionRepository.save(username: trimmedUsername)
    }
}
