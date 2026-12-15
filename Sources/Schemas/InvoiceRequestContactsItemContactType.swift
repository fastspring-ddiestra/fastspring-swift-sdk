import Foundation

/// Role of the contact in the invoice.
public enum InvoiceRequestContactsItemContactType: String, Codable, Hashable, CaseIterable, Sendable {
    case deliverTo
    case billTo
}