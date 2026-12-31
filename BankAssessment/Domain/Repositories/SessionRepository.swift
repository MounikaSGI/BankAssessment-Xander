import Foundation

protocol SessionRepository {
    var currentUsername: String? { get }
    func save(username: String)
    func clear()
}
