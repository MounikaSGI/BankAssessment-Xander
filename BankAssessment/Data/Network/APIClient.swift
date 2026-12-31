import Foundation

protocol APIClient {
    func get<T: Decodable>(_ type: T.Type, from url: URL) async throws -> T
}
