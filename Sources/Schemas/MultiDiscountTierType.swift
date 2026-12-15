import Foundation

/// Discount type for this tier.
public enum MultiDiscountTierType: String, Codable, Hashable, CaseIterable, Sendable {
    case percent
    case flat
}