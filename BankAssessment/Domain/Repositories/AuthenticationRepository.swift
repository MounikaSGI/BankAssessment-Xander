import Foundation

protocol AuthenticationRepository: Sendable {
    func authenticate(username: String, password: String) throws
}
