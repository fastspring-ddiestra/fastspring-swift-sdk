import Foundation

public struct GetProductPriceSuccessResponse: Codable, Hashable, Sendable {
    /// The current page number of results.
    public let page: Int?
    /// The number of items per page.
    public let limit: Int?
    public let products: [GetProductPriceSuccessResponseProductsItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        page: Int? = nil,
        limit: Int? = nil,
        products: [GetProductPriceSuccessResponseProductsItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.page = page
        self.limit = limit
        self.products = products
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.page = try container.decodeIfPresent(Int.self, forKey: .page)
        self.limit = try container.decodeIfPresent(Int.self, forKey: .limit)
        self.products = try container.decodeIfPresent([GetProductPriceSuccessResponseProductsItem].self, forKey: .products)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.page, forKey: .page)
        try container.encodeIfPresent(self.limit, forKey: .limit)
        try container.encodeIfPresent(self.products, forKey: .products)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case page
        case limit
        case products
    }
}