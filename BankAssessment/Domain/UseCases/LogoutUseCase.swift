import Foundation

protocol LogoutUseCase: Sendable {
    func execute()
}

struct DefaultLogoutUseCase: LogoutUseCase {
    private let sessionRepository: SessionRepository

    init(sessionRepository: SessionRepository) {
        self.sessionRepository = sessionRepository
    }

    func execute() {
        sessionRepository.clear()
    }
}
