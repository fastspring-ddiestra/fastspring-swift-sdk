import Foundation

/// Current status of the quote.
public enum ListAllQuotesResponseEmbeddedQuotesItemStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case open = "OPEN"
    case canceled = "CANCELED"
    case awaitingPayment = "AWAITING_PAYMENT"
    case completed = "COMPLETED"
    case expired = "EXPIRED"
}