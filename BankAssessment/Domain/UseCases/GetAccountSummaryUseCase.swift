import Foundation

protocol GetAccountSummaryUseCase: Sendable {
    func execute() async throws -> AccountSummary
}

struct DefaultGetAccountSummaryUseCase: GetAccountSummaryUseCase {
    private let customerRepository: CustomerRepository
    private let accountRepository: AccountRepository

    init(
        customerRepository: CustomerRepository,
        accountRepository: AccountRepository
    ) {
        self.customerRepository = customerRepository
        self.accountRepository = accountRepository
    }

    func execute() async throws -> AccountSummary {
        async let customer = customerRepository.fetchSignedInCustomer()
        async let accounts = accountRepository.fetchAccounts()
        return try await AccountSummary(customer: customer, accounts: accounts)
    }
}
