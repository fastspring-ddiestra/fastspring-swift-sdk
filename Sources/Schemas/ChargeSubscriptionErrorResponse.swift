import Foundation

/// Error response schema returned when a subscription is rejected outright and cannot be charged. This is now limited to two cases: a hard decline on the last rebill attempt with no payment method update since, or a subscription that has exceeded its max retry limit. Routine payment failures (insufficient funds, soft decline, etc.) no longer return this response — see `ChargeSubscriptionResponse` (200) instead.
public struct ChargeSubscriptionErrorResponse: Codable, Hashable, Sendable {
    public let subscriptions: [ChargeSubscriptionErrorResponseSubscriptionsItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscriptions: [ChargeSubscriptionErrorResponseSubscriptionsItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subscriptions = subscriptions
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subscriptions = try container.decodeIfPresent([ChargeSubscriptionErrorResponseSubscriptionsItem].self, forKey: .subscriptions)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.subscriptions, forKey: .subscriptions)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case subscriptions
    }
}