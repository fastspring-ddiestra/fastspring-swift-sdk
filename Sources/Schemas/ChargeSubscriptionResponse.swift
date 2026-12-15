import Foundation

/// Response schema for the charge request as a whole. Note this schema covers both per-subscription successes and per-subscription payment failures (e.g., insufficient funds, soft decline) — those failures no longer trigger a `400` and instead appear here with `result: error`. Only requests that FastSpring rejects outright (hard decline blocking retry, or max retries exceeded) return a `400` with `ChargeSubscriptionErrorResponse` instead.
public struct ChargeSubscriptionResponse: Codable, Hashable, Sendable {
    public let subscriptions: [ChargeSubscriptionResponseSubscriptionsItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscriptions: [ChargeSubscriptionResponseSubscriptionsItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subscriptions = subscriptions
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subscriptions = try container.decodeIfPresent([ChargeSubscriptionResponseSubscriptionsItem].self, forKey: .subscriptions)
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