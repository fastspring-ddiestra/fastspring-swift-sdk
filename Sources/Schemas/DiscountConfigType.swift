import Foundation

/// Discount type. **(Beta)** Must be `flat` when `orderLevelDiscount` is `true`.
public enum DiscountConfigType: String, Codable, Hashable, CaseIterable, Sendable {
    case percent
    case flat
}