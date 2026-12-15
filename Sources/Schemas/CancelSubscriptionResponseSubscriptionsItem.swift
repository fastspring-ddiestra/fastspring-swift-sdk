import Foundation

public struct CancelSubscriptionResponseSubscriptionsItem: Codable, Hashable, Sendable {
    /// The unique identifier of the subscription that was canceled.
    public let subscription: String?
    /// The action performed on the subscription.
    public let action: String?
    /// The result of the cancellation request (e.g., success or error).
    public let result: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscription: String? = nil,
        action: String? = nil,
        result: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subscription = subscription
        self.action = action
        self.result = result
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subscription = try container.decodeIfPresent(String.self, forKey: .subscription)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case subscription
        case action
        case result
    }
}