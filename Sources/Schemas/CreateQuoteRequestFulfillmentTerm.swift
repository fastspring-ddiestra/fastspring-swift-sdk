import Foundation

/// Defines when the quote is fulfilled (e.g., ON_PAYMENT).
public enum CreateQuoteRequestFulfillmentTerm: String, Codable, Hashable, CaseIterable, Sendable {
    case onPayment = "ON_PAYMENT"
    case onQuoteAcceptance = "ON_QUOTE_ACCEPTANCE"
}