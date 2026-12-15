import Foundation

/// Invoice classification type
public enum InvoiceType: String, Codable, Hashable, CaseIterable, Sendable {
    case creditMemo = "CREDIT_MEMO"
    case invoice = "INVOICE"
    case fullTaxRefund = "FULL_TAX_REFUND"
    case partialRefund = "PARTIAL_REFUND"
    case fullRefund = "FULL_REFUND"
    case paymentInvoice = "PAYMENT_INVOICE"
}