import Foundation

public struct GetAllOrders: Codable, Hashable, Sendable {
    /// The action performed by the API call.
    public let action: String?
    /// Indicates that the request has succeeded or failed.
    public let result: String?
    /// The page number of results returned.
    public let page: Int?
    /// The limit of how many objects were returned per page.
    public let limit: Int?
    /// The next page number of results returned.
    public let nextPage: Int?
    /// The total number of order IDs returned.
    public let total: Int?
    /// Either a list of order ID strings (when the call was made with no filter parameters) or a list of full order objects (when the call was made with filters such as `begin`/`end` or `days`).
    public let orders: [GetAllOrdersOrdersItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String? = nil,
        result: String? = nil,
        page: Int? = nil,
        limit: Int? = nil,
        nextPage: Int? = nil,
        total: Int? = nil,
        orders: [GetAllOrdersOrdersItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.result = result
        self.page = page
        self.limit = limit
        self.nextPage = nextPage
        self.total = total
        self.orders = orders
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
        self.orders = try container.decodeIfPresent([GetAllOrdersOrdersItem].self, forKey: .orders)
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
        try container.encodeIfPresent(self.orders, forKey: .orders)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case result
        case page
        case limit
        case nextPage
        case total
        case orders
    }
}