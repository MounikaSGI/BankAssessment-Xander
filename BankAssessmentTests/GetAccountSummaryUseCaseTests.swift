import Foundation
import Testing
@testable import Practice

struct GetAccountSummaryUseCaseTests {
    @Test func successfulCustomerRetrievalReturnsExpectedSummary() async throws {
        let customer = Customer(
            id: 1,
            name: "Leanne Graham",
            username: "Bret",
            email: "Sincere@april.biz"
        )
        let accounts = [
            Account(
                id: "current-1234",
                type: .current,
                maskedNumber: "**** 1234",
                availableBalance: Decimal(string: "5250.00")!
            )
        ]

        let useCase = DefaultGetAccountSummaryUseCase(
            customerRepository: FakeCustomerRepository(result: .success(customer)),
            accountRepository: FakeAccountRepository(accounts: accounts)
        )

        let summary = try await useCase.execute()

        #expect(summary.customer == customer)
        #expect(summary.accounts == accounts)
    }

    @Test func apiFailureSurfacesCustomerError() async {
        let useCase = DefaultGetAccountSummaryUseCase(
            customerRepository: FakeCustomerRepository(result: .failure(CustomerError.unavailable)),
            accountRepository: FakeAccountRepository(accounts: [])
        )

        await #expect(throws: CustomerError.unavailable) {
            try await useCase.execute()
        }
    }
}

@MainActor
struct HomeViewModelTests {
    @Test func successfulLoadProducesLoadedState() async {
        let summaryCustomer = Customer(
            id: 1,
            name: "Leanne Graham",
            username: "Bret",
            email: "Sincere@april.biz"
        )
        let viewModel = HomeViewModel(
            getAccountSummaryUseCase: FakeGetAccountSummaryUseCase(
                result: .success(
                    AccountSummary(customer: summaryCustomer, accounts: [])
                )
            )
        )

        await viewModel.loadIfNeeded()

        #expect(viewModel.state == .loaded(AccountSummary(customer: summaryCustomer, accounts: [])))
        #expect(viewModel.customer == summaryCustomer)
    }

    @Test func failedLoadProducesErrorState() async {
        let viewModel = HomeViewModel(
            getAccountSummaryUseCase: FakeGetAccountSummaryUseCase(
                result: .failure(CustomerError.unavailable)
            )
        )

        await viewModel.loadIfNeeded()

        #expect(viewModel.state == .failed(CustomerError.unavailable.localizedDescription))
    }

    @Test func switchingTabsDoesNotRepeatSuccessfulNetworkLoad() async {
        let fake = FakeGetAccountSummaryUseCase(
            result: .success(
                AccountSummary(
                    customer: Customer(id: 1, name: "Leanne Graham", username: "Bret", email: "Sincere@april.biz"),
                    accounts: []
                )
            )
        )
        let viewModel = HomeViewModel(getAccountSummaryUseCase: fake)

        await viewModel.loadIfNeeded()
        await viewModel.loadIfNeeded()

        #expect(fake.callCount == 1)
    }
}
