import Foundation

public struct UpdateSubscriptionResponseSubscriptionsItem: Codable, Hashable, Sendable {
    /// The unique identifier of the subscription.
    public let subscription: String?
    /// The action performed on the subscription.
    public let action: String?
    /// The result of the action (e.g., success or error).
    public let result: String?
    /// Indicates whether proration was applied to the subscription update.
    public let prorated: Bool?
    /// Details of proration calculations, if applicable.
    public let proration: UpdateSubscriptionResponseSubscriptionsItemProration?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscription: String? = nil,
        action: String? = nil,
        result: String? = nil,
        prorated: Bool? = nil,
        proration: UpdateSubscriptionResponseSubscriptionsItemProration? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subscription = subscription
        self.action = action
        self.result = result
        self.prorated = prorated
        self.proration = proration
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subscription = try container.decodeIfPresent(String.self, forKey: .subscription)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.prorated = try container.decodeIfPresent(Bool.self, forKey: .prorated)
        self.proration = try container.decodeIfPresent(UpdateSubscriptionResponseSubscriptionsItemProration.self, forKey: .proration)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.prorated, forKey: .prorated)
        try container.encodeIfPresent(self.proration, forKey: .proration)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case subscription
        case action
        case result
        case prorated
        case proration
    }
}