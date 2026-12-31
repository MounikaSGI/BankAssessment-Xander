import Foundation

struct AccountSummary: Equatable, Sendable {
    let customer: Customer
    let accounts: [Account]
}
