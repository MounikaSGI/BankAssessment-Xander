import Foundation

protocol APIClient: Sendable {
    func get<T: Decodable>(_ type: T.Type, from url: URL) async throws -> T
}
