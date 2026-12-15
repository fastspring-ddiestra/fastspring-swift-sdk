import Foundation

/// One-time setup fee details.
public struct GetProductsByPthProductsItemPricingSetupFee: Codable, Hashable, Sendable {
    /// The price of the setup fee in different currencies.
    public let price: GetProductsByPthProductsItemPricingSetupFeePrice?
    /// Title for the setup fee.
    public let title: GetProductsByPthProductsItemPricingSetupFeeTitle?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        price: GetProductsByPthProductsItemPricingSetupFeePrice? = nil,
        title: GetProductsByPthProductsItemPricingSetupFeeTitle? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.price = price
        self.title = title
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.price = try container.decodeIfPresent(GetProductsByPthProductsItemPricingSetupFeePrice.self, forKey: .price)
        self.title = try container.decodeIfPresent(GetProductsByPthProductsItemPricingSetupFeeTitle.self, forKey: .title)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.price, forKey: .price)
        try container.encodeIfPresent(self.title, forKey: .title)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case price
        case title
    }
}