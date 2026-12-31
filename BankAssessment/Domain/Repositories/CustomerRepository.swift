import Foundation

protocol CustomerRepository {
    func fetchSignedInCustomer() async throws -> Customer
}
