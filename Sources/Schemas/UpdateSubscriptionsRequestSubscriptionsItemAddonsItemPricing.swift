import Foundation

/// Pricing details for the add-on.
public struct UpdateSubscriptionsRequestSubscriptionsItemAddonsItemPricing: Codable, Hashable, Sendable {
    /// Price for the add-on in various currencies.
    public let price: UpdateSubscriptionsRequestSubscriptionsItemAddonsItemPricingPrice?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        price: UpdateSubscriptionsRequestSubscriptionsItemAddonsItemPricingPrice? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.price = price
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.price = try container.decodeIfPresent(UpdateSubscriptionsRequestSubscriptionsItemAddonsItemPricingPrice.self, forKey: .price)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.price, forKey: .price)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case price
    }
}