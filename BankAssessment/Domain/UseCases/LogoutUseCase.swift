import Foundation

protocol LogoutUseCase {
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
