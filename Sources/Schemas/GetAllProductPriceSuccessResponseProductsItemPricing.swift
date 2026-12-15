import Foundation

/// Pricing details for the product in different regions.
public struct GetAllProductPriceSuccessResponseProductsItemPricing: Codable, Hashable, Sendable {
    /// Pricing details for the US region.
    public let us: GetAllProductPriceSuccessResponseProductsItemPricingUs?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        us: GetAllProductPriceSuccessResponseProductsItemPricingUs? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.us = us
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.us = try container.decodeIfPresent(GetAllProductPriceSuccessResponseProductsItemPricingUs.self, forKey: .us)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.us, forKey: .us)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case us = "US"
    }
}