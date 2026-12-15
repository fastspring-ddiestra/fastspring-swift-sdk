import Foundation

/// One entry per product in the request. Each product is created or updated independently, so a
/// single response can mix created and updated products: check `action` on each entry.
public struct CreateOrUpdateProductsResponse: Codable, Hashable, Sendable {
    public let products: [CreateOrUpdateProductsResponseProductsItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        products: [CreateOrUpdateProductsResponseProductsItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.products = products
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.products = try container.decodeIfPresent([CreateOrUpdateProductsResponseProductsItem].self, forKey: .products)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.products, forKey: .products)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case products
    }
}