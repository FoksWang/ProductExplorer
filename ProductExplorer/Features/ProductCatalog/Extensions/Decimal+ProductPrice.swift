import Foundation

extension FormatStyle where Self == Decimal.FormatStyle.Currency {

    static var productPrice: Self {
        .currency(code: "USD")
    }
}
