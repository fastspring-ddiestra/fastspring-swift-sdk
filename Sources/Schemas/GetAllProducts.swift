import Foundation

public struct GetAllProducts: Codable, Hashable, Sendable {
    /// The action performed by the API call.
    public let action: String?
    /// The result of the action (e.g., success or error).
    public let result: String?
    /// The page number of results returned.
    public let page: Int?
    /// The limit of how many objects were returned per page.
    public let limit: Int?
    /// The next page number of results returned.
    public let nextPage: Int?
    /// The total number of product paths returned.
    public let total: Int?
    /// List of product paths.
    public let products: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String? = nil,
        result: String? = nil,
        page: Int? = nil,
        limit: Int? = nil,
        nextPage: Int? = nil,
        total: Int? = nil,
        products: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.result = result
        self.page = page
        self.limit = limit
        self.nextPage = nextPage
        self.total = total
        self.products = products
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.page = try container.decodeIfPresent(Int.self, forKey: .page)
        self.limit = try container.decodeIfPresent(Int.self, forKey: .limit)
        self.nextPage = try container.decodeIfPresent(Int.self, forKey: .nextPage)
        self.total = try container.decodeIfPresent(Int.self, forKey: .total)
        self.products = try container.decodeIfPresent([String].self, forKey: .products)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.page, forKey: .page)
        try container.encodeIfPresent(self.limit, forKey: .limit)
        try container.encodeIfPresent(self.nextPage, forKey: .nextPage)
        try container.encodeIfPresent(self.total, forKey: .total)
        try container.encodeIfPresent(self.products, forKey: .products)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case result
        case page
        case limit
        case nextPage
        case total
        case products
    }
}