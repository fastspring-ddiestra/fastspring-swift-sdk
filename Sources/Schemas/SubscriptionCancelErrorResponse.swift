import Foundation

/// Response schema for errors that occur during subscription cancellation.
public struct SubscriptionCancelErrorResponse: Codable, Hashable, Sendable {
    /// The unique identifier of the subscription for which the cancellation failed.
    public let subscription: String?
    /// The action attempted on the subscription.
    public let action: String?
    /// The result of the cancellation attempt (e.g., success or error).
    public let result: String?
    /// Details about the error that occurred during the cancellation attempt.
    public let error: SubscriptionCancelErrorResponseError?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscription: String? = nil,
        action: String? = nil,
        result: String? = nil,
        error: SubscriptionCancelErrorResponseError? = nil,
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
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.error = try container.decodeIfPresent(SubscriptionCancelErrorResponseError.self, forKey: .error)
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