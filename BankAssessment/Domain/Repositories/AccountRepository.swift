import Foundation

protocol AccountRepository: Sendable {
    func fetchAccounts() async throws -> [Account]
}
