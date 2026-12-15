import Foundation

/// Error response when a subscription history cannot be retrieved.
public struct SubscriptionHistoryErrorResponse: Codable, Hashable, Sendable {
    /// Array containing details of the subscription and error.
    public let subscriptions: [SubscriptionHistoryErrorResponseSubscriptionsItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscriptions: [SubscriptionHistoryErrorResponseSubscriptionsItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subscriptions = subscriptions
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subscriptions = try container.decodeIfPresent([SubscriptionHistoryErrorResponseSubscriptionsItem].self, forKey: .subscriptions)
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