import Foundation

protocol RestoreSessionUseCase: Sendable {
    func execute() -> String?
}

struct DefaultRestoreSessionUseCase: RestoreSessionUseCase {
    private let sessionRepository: SessionRepository

    init(sessionRepository: SessionRepository) {
        self.sessionRepository = sessionRepository
    }

    func execute() -> String? {
        sessionRepository.currentUsername
    }
}
