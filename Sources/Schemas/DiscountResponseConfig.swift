import Foundation

public struct DiscountResponseConfig: Codable, Hashable, Sendable {
    /// Discount type. **(Beta)** Must be `flat` when `orderLevelDiscount` is `true`.
    public let type: DiscountConfigType?
    /// Percentage amount to discount. Required when `type` is `percent`. Decimal values are accepted.
    public let percent: Double?
    /// Per-currency flat discount amounts. Required when `type` is `flat`. All values must be greater than `0`.
    public let amount: DiscountConfigAmount?
    /// Indicates whether this coupon uses a multi-tier discount configuration.
    public let hasMultipleDiscounts: Bool?
    /// Array of multi-tier discount configurations. Populated only when `hasMultipleDiscounts` is `true`.
    public let discounts: [MultiDiscountTier]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        type: DiscountConfigType? = nil,
        percent: Double? = nil,
        amount: DiscountConfigAmount? = nil,
        hasMultipleDiscounts: Bool? = nil,
        discounts: [MultiDiscountTier]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.type = type
        self.percent = percent
        self.amount = amount
        self.hasMultipleDiscounts = hasMultipleDiscounts
        self.discounts = discounts
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.decodeIfPresent(DiscountConfigType.self, forKey: .type)
        self.percent = try container.decodeIfPresent(Double.self, forKey: .percent)
        self.amount = try container.decodeIfPresent(DiscountConfigAmount.self, forKey: .amount)
        self.hasMultipleDiscounts = try container.decodeIfPresent(Bool.self, forKey: .hasMultipleDiscounts)
        self.discounts = try container.decodeIfPresent([MultiDiscountTier].self, forKey: .discounts)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.type, forKey: .type)
        try container.encodeIfPresent(self.percent, forKey: .percent)
        try container.encodeIfPresent(self.amount, forKey: .amount)
        try container.encodeIfPresent(self.hasMultipleDiscounts, forKey: .hasMultipleDiscounts)
        try container.encodeIfPresent(self.discounts, forKey: .discounts)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
        case percent
        case amount
        case hasMultipleDiscounts
        case discounts
    }
}