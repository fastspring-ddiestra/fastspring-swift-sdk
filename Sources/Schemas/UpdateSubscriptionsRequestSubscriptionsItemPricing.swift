import Foundation

/// Pricing and discount details for the subscription.
public struct UpdateSubscriptionsRequestSubscriptionsItemPricing: Codable, Hashable, Sendable {
    /// Base price for the subscription in various currencies.
    public let price: UpdateSubscriptionsRequestSubscriptionsItemPricingPrice?
    public let discount: DiscountSubscription?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        price: UpdateSubscriptionsRequestSubscriptionsItemPricingPrice? = nil,
        discount: DiscountSubscription? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.price = price
        self.discount = discount
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.price = try container.decodeIfPresent(UpdateSubscriptionsRequestSubscriptionsItemPricingPrice.self, forKey: .price)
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