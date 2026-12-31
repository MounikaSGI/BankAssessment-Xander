import Foundation

nonisolated struct LocalAccountRepository: AccountRepository {
    func fetchAccounts() async throws -> [Account] {
        [
            Account(
                id: "current-1234",
                type: .current,
                maskedNumber: "**** 1234",
                availableBalance: Decimal(string: "5250.00")!
            ),
            Account(
                id: "savings-5678",
                type: .savings,
                maskedNumber: "**** 5678",
                availableBalance: Decimal(string: "12750.00")!
            ),
            Account(
                id: "credit-9012",
                type: .creditCard,
                maskedNumber: "**** 9012",
                availableBalance: Decimal(string: "1200.00")!
            )
        ]
    }
}
