import Foundation
@testable import Practice

final class InMemorySessionRepository: SessionRepository, @unchecked Sendable {
    private(set) var currentUsername: String?

    func save(username: String) {
        currentUsername = username
    }

    func clear() {
        currentUsername = nil
    }
}

struct FakeCustomerRepository: CustomerRepository {
    let result: Result<Customer, Error>

    func fetchSignedInCustomer() async throws -> Customer {
        try result.get()
    }
}

struct FakeAccountRepository: AccountRepository {
    let accounts: [Account]

    func fetchAccounts() async throws -> [Account] {
        accounts
    }
}

final class FakeGetAccountSummaryUseCase: GetAccountSummaryUseCase, @unchecked Sendable {
    private let result: Result<AccountSummary, Error>
    private(set) var callCount = 0

    init(result: Result<AccountSummary, Error>) {
        self.result = result
    }

    func execute() async throws -> AccountSummary {
        callCount += 1
        return try result.get()
    }
}
