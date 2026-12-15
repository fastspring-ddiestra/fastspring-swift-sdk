import Foundation

public struct CreateorupdateProductOffersRequestProductsItem: Codable, Hashable, Sendable {
    /// The unique identifier for the product.
    public let product: String?
    public let offers: [CreateorupdateProductOffersRequestProductsItemOffersItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        product: String? = nil,
        offers: [CreateorupdateProductOffersRequestProductsItemOffersItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.product = product
        self.offers = offers
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.offers = try container.decodeIfPresent([CreateorupdateProductOffersRequestProductsItemOffersItem].self, forKey: .offers)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeIfPresent(self.offers, forKey: .offers)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case product
        case offers
    }
}