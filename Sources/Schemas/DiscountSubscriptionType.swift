import Foundation

/// Type of discount (amount or percent).
public enum DiscountSubscriptionType: String, Codable, Hashable, CaseIterable, Sendable {
    case amount
    case percent
}