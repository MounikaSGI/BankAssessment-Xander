import Foundation

enum CurrencyFormatting {
    private static let gbpFormatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "GBP"
        formatter.locale = Locale(identifier: "en_GB")
        return formatter
    }()

    static func gbp(_ amount: Decimal) -> String {
        gbpFormatter.string(from: amount as NSDecimalNumber) ?? "£0.00"
    }
}
