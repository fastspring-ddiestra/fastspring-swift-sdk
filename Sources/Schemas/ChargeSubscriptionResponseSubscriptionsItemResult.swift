import Foundation

/// Result of the charge attempt for this subscription.
public enum ChargeSubscriptionResponseSubscriptionsItemResult: String, Codable, Hashable, CaseIterable, Sendable {
    case success
    case error
}