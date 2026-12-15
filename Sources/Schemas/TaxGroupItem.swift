import Foundation

public struct TaxGroupItem: Codable, Hashable, Sendable {
    /// Product identifier (may be a catalog path or a virtual/non-catalog name).
    public let product: String
    /// Pricing container for overrides and virtual/non-catalog items.
    public let pricing: TaxGroupItemPricing?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        product: String,
        pricing: TaxGroupItemPricing? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.product = product
        self.pricing = pricing
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.product = try container.decode(String.self, forKey: .product)
        self.pricing = try container.decodeIfPresent(TaxGroupItemPricing.self, forKey: .pricing)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.product, forKey: .product)
        try container.encodeIfPresent(self.pricing, forKey: .pricing)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case product
        case pricing
    }
}