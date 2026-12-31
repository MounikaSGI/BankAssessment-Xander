import Foundation

enum AccountType: String, Equatable, Sendable {
    case current = "Current Account"
    case savings = "Savings Account"
    case creditCard = "Credit Card"
}

struct Account: Equatable, Identifiable, Sendable {
    let id: String
    let type: AccountType
    let maskedNumber: String
    let availableBalance: Decimal
}
