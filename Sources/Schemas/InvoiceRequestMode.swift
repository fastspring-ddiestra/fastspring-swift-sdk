import Foundation

/// Mode used to create the invoice (test or live).
public enum InvoiceRequestMode: String, Codable, Hashable, CaseIterable, Sendable {
    case test = "TEST"
    case live = "LIVE"
}