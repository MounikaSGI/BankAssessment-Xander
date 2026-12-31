import Foundation

protocol SessionRepository: Sendable {
    var currentUsername: String? { get }
    func save(username: String)
    func clear()
}
