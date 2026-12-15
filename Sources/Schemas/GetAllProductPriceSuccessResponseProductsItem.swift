import Foundation

public struct GetAllProductPriceSuccessResponseProductsItem: Codable, Hashable, Sendable {
    /// The action performed to retrieve the pricing.
    public let action: String?
    /// The result of the action (e.g., success or error).
    public let result: String?
    /// The product path identifier.
    public let product: String?
    /// Pricing details for the product in different regions.
    public let pricing: GetAllProductPriceSuccessResponseProductsItemPricing?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String? = nil,
        result: String? = nil,
        product: String? = nil,
        pricing: GetAllProductPriceSuccessResponseProductsItemPricing? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.result = result
        self.product = product
        self.pricing = pricing
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.pricing = try container.decodeIfPresent(GetAllProductPriceSuccessResponseProductsItemPricing.self, forKey: .pricing)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeIfPresent(self.pricing, forKey: .pricing)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case result
        case product
        case pricing
    }
}