import Foundation

/// Invoice lifecycle status (uppercase).
/// - OPEN: Awaiting finalization
/// - PENDING: Awaiting payment
/// - PAYMENT_ACCEPTED: Payment processing
/// - COMPLETE: Fully completed
/// - PAID: Legacy status (deprecated, use COMPLETE)
/// - CANCELED: Canceled before completion
/// - VOID: Voided after completion
public enum InvoiceStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case canceled = "CANCELED"
    case open = "OPEN"
    case paymentAccepted = "PAYMENT_ACCEPTED"
    case complete = "COMPLETE"
    case paid = "PAID"
    case pending = "PENDING"
    case void = "VOID"
}