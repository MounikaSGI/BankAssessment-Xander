import Foundation

protocol AuthenticationRepository {
    func authenticate(username: String, password: String) throws
}
