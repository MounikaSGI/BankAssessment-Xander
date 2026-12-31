import Foundation

nonisolated final class UserDefaultsSessionRepository: SessionRepository, @unchecked Sendable {
    private let defaults: UserDefaults
    private let key = "harbor.session.username"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    var currentUsername: String? {
        defaults.string(forKey: key)
    }

    func save(username: String) {
        defaults.set(username, forKey: key)
    }

    func clear() {
        defaults.removeObject(forKey: key)
    }
}
