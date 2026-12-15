import Foundation

/// Discount applied to the subscription.
public struct DiscountSubscription: Codable, Hashable, Sendable {
    /// Type of discount (amount or percent).
    public let type: DiscountSubscriptionType?
    /// Fixed discount amount.
    public let amount: Double?
    /// Percentage discount.
    public let percentage: Double?
    /// Duration of the discount (number of billing periods or "all" for indefinite).
    public let duration: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        type: DiscountSubscriptionType? = nil,
        amount: Double? = nil,
        percentage: Double? = nil,
        duration: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.type = type
        self.amount = amount
        self.percentage = percentage
        self.duration = duration
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.decodeIfPresent(DiscountSubscriptionType.self, forKey: .type)
        self.amount = try container.decodeIfPresent(Double.self, forKey: .amount)
        self.percentage = try container.decodeIfPresent(Double.self, forKey: .percentage)
        self.duration = try container.decodeIfPresent(String.self, forKey: .duration)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.type, forKey: .type)
        try container.encodeIfPresent(self.amount, forKey: .amount)
        try container.encodeIfPresent(self.percentage, forKey: .percentage)
        try container.encodeIfPresent(self.duration, forKey: .duration)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
        case amount
        case percentage
        case duration
    }
}