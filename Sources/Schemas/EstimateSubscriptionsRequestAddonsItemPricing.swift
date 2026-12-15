import Foundation

/// Price override or discount for the add-on.
public struct EstimateSubscriptionsRequestAddonsItemPricing: Codable, Hashable, Sendable {
    /// Per-currency price map for the add-on.
    public let price: EstimateSubscriptionsRequestAddonsItemPricingPrice?
    public let discount: DiscountSubscription?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        price: EstimateSubscriptionsRequestAddonsItemPricingPrice? = nil,
        discount: DiscountSubscription? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.price = price
        self.discount = discount
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.price = try container.decodeIfPresent(EstimateSubscriptionsRequestAddonsItemPricingPrice.self, forKey: .price)
        self.discount = try container.decodeIfPresent(DiscountSubscription.self, forKey: .discount)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.price, forKey: .price)
        try container.encodeIfPresent(self.discount, forKey: .discount)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case price
        case discount
    }
}