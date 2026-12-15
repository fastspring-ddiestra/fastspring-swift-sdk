import Foundation

public enum ListQuotesRequestStatusesItem: String, Codable, Hashable, CaseIterable, Sendable {
    case open = "OPEN"
    case canceled = "CANCELED"
    case awaitingPayment = "AWAITING_PAYMENT"
    case completed = "COMPLETED"
    case expired = "EXPIRED"
}