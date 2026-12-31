import SwiftUI

struct AccountDetailView: View {
    let account: Account
    let customerName: String

    var body: some View {
        List {
            Section("Account") {
                LabeledContent("Type", value: account.type.rawValue)
                LabeledContent("Number", value: account.maskedNumber)
                LabeledContent("Available balance", value: CurrencyFormatting.gbp(account.availableBalance))
            }

            Section("Customer") {
                LabeledContent("Name", value: customerName)
            }

            Section {
                Text("Account numbers and balances are locally mocked for this demo. JSONPlaceholder does not provide banking data.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle(account.type.rawValue)
        .navigationBarTitleDisplayMode(.inline)
    }
}
