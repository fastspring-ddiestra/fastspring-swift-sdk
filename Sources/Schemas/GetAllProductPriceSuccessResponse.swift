import Foundation

public struct GetAllProductPriceSuccessResponse: Codable, Hashable, Sendable {
    /// The current page number of results.
    public let page: Int?
    /// The number of items per page.
    public let limit: Int?
    /// The next page number of results returned.
    public let nextPage: Int?
    public let products: [GetAllProductPriceSuccessResponseProductsItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        page: Int? = nil,
        limit: Int? = nil,
        nextPage: Int? = nil,
        products: [GetAllProductPriceSuccessResponseProductsItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.page = page
        self.limit = limit
        self.nextPage = nextPage
        self.products = products
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.page = try container.decodeIfPresent(Int.self, forKey: .page)
        self.limit = try container.decodeIfPresent(Int.self, forKey: .limit)
        self.nextPage = try container.decodeIfPresent(Int.self, forKey: .nextPage)
        self.products = try container.decodeIfPresent([GetAllProductPriceSuccessResponseProductsItem].self, forKey: .products)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.page, forKey: .page)
        try container.encodeIfPresent(self.limit, forKey: .limit)
        try container.encodeIfPresent(self.nextPage, forKey: .nextPage)
        try container.encodeIfPresent(self.products, forKey: .products)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case page
        case limit
        case nextPage
        case products
    }
}