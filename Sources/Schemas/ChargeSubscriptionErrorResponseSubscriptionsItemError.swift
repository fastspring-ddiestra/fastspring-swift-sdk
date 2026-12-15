import Foundation

public struct ChargeSubscriptionErrorResponseSubscriptionsItemError: Codable, Hashable, Sendable {
    /// Description of the error encountered during the subscription charge attempt. New cases: "Last transaction was hard decline. Retry is blocked until payment method updated." when the buyer has had a hard decline on the last rebill attempt and hasn't updated their payment method, and "Max retries reached." when the buyer has had repeated soft failures over the max retry limit.
    public let subscription: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscription: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subscription = subscription
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subscription = try container.decodeIfPresent(String.self, forKey: .subscription)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.subscription, forKey: .subscription)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case subscription
    }
}