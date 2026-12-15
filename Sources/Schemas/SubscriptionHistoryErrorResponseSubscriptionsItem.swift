import Foundation

public struct SubscriptionHistoryErrorResponseSubscriptionsItem: Codable, Hashable, Sendable {
    /// Action being performed.
    public let action: String?
    /// The unique identifier of the subscription.
    public let subscription: String?
    /// Result of the action.
    public let result: String?
    /// Details about the error encountered.
    public let error: SubscriptionHistoryErrorResponseSubscriptionsItemError?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String? = nil,
        subscription: String? = nil,
        result: String? = nil,
        error: SubscriptionHistoryErrorResponseSubscriptionsItemError? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.subscription = subscription
        self.result = result
        self.error = error
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.subscription = try container.decodeIfPresent(String.self, forKey: .subscription)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.error = try container.decodeIfPresent(SubscriptionHistoryErrorResponseSubscriptionsItemError.self, forKey: .error)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.error, forKey: .error)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case subscription
        case result
        case error
    }
}