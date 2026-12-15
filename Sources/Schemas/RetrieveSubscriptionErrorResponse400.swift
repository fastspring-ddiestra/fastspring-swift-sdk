import Foundation

/// Schema for an error response when a subscription-related action fails.
public struct RetrieveSubscriptionErrorResponse400: Codable, Hashable, Sendable {
    /// The API action performed.
    public let action: String?
    /// The unique identifier for the subscription.
    public let subscription: String?
    /// The outcome of the API request. Will be 'error' for an error response.
    public let result: String?
    /// Details of the error.
    public let error: RetrieveSubscriptionErrorResponse400Error?
    /// An array of related subscription responses, including individual results and errors.
    public let subscriptions: [RetrieveSubscriptionErrorResponse400SubscriptionsItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String? = nil,
        subscription: String? = nil,
        result: String? = nil,
        error: RetrieveSubscriptionErrorResponse400Error? = nil,
        subscriptions: [RetrieveSubscriptionErrorResponse400SubscriptionsItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.subscription = subscription
        self.result = result
        self.error = error
        self.subscriptions = subscriptions
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.subscription = try container.decodeIfPresent(String.self, forKey: .subscription)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.error = try container.decodeIfPresent(RetrieveSubscriptionErrorResponse400Error.self, forKey: .error)
        self.subscriptions = try container.decodeIfPresent([RetrieveSubscriptionErrorResponse400SubscriptionsItem].self, forKey: .subscriptions)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.error, forKey: .error)
        try container.encodeIfPresent(self.subscriptions, forKey: .subscriptions)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case subscription
        case result
        case error
        case subscriptions
    }
}