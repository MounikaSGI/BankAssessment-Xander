import SwiftUI

struct AccountRowView: View {
    let account: Account

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: iconName)
                .font(.title2)
                .foregroundStyle(.tint)
                .frame(width: 32)
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 4) {
                Text(account.type.rawValue)
                    .font(.headline)
                Text(account.maskedNumber)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text(CurrencyFormatting.gbp(account.availableBalance))
                .font(.headline.monospacedDigit())
        }
        .padding(.vertical, 4)
        .accessibilityElement(children: .combine)
        .accessibilityLabel(accessibilityText)
    }

    private var iconName: String {
        switch account.type {
        case .current:
            return "building.columns"
        case .savings:
            return "banknote"
        case .creditCard:
            return "creditcard"
        }
    }

    private var accessibilityText: String {
        "\(account.type.rawValue), account number \(account.maskedNumber), available balance \(CurrencyFormatting.gbp(account.availableBalance))"
    }
}
