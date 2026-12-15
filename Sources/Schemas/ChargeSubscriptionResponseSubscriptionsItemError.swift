import Foundation

/// Present only when `result` is `error`.
public struct ChargeSubscriptionResponseSubscriptionsItemError: Codable, Hashable, Sendable {
    /// The decline reason.
    public let subscription: String?
    /// The detailed decline reason.
    public let reasonCodeMessage: String?
    /// Whether FastSpring will retry this charge later. `false` means it will not retry again.
    public let retry: Bool?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscription: String? = nil,
        reasonCodeMessage: String? = nil,
        retry: Bool? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subscription = subscription
        self.reasonCodeMessage = reasonCodeMessage
        self.retry = retry
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subscription = try container.decodeIfPresent(String.self, forKey: .subscription)
        self.reasonCodeMessage = try container.decodeIfPresent(String.self, forKey: .reasonCodeMessage)
        self.retry = try container.decodeIfPresent(Bool.self, forKey: .retry)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.reasonCodeMessage, forKey: .reasonCodeMessage)
        try container.encodeIfPresent(self.retry, forKey: .retry)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case subscription
        case reasonCodeMessage
        case retry
    }
}