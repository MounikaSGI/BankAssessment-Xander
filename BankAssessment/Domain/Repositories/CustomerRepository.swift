import Foundation

protocol CustomerRepository: Sendable {
    func fetchSignedInCustomer() async throws -> Customer
}
