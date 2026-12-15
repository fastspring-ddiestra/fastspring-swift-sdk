import Foundation

public struct ChargeSubscriptionResponseSubscriptionsItem: Codable, Hashable, Sendable {
    /// Identifier of the charged subscription.
    public let subscription: String?
    /// Action performed (e.g., subscription.charge).
    public let action: String?
    /// Result of the charge attempt for this subscription.
    public let result: ChargeSubscriptionResponseSubscriptionsItemResult?
    /// Present only when `result` is `error`.
    public let error: ChargeSubscriptionResponseSubscriptionsItemError?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscription: String? = nil,
        action: String? = nil,
        result: ChargeSubscriptionResponseSubscriptionsItemResult? = nil,
        error: ChargeSubscriptionResponseSubscriptionsItemError? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subscription = subscription
        self.action = action
        self.result = result
        self.error = error
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subscription = try container.decodeIfPresent(String.self, forKey: .subscription)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(ChargeSubscriptionResponseSubscriptionsItemResult.self, forKey: .result)
        self.error = try container.decodeIfPresent(ChargeSubscriptionResponseSubscriptionsItemError.self, forKey: .error)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.error, forKey: .error)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case subscription
        case action
        case result
        case error
    }
}