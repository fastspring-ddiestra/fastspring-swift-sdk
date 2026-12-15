import Foundation

/// Optional. Simulates the charge outcome instead of performing a real transaction, for testing purposes.
public enum ChargeSubscriptionRequestSubscriptionsItemSimulate: String, Codable, Hashable, CaseIterable, Sendable {
    case failure
    case success
}