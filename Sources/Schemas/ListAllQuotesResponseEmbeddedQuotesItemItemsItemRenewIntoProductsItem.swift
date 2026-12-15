import Foundation

/// Details of the product that this item renews into.
public struct ListAllQuotesResponseEmbeddedQuotesItemItemsItemRenewIntoProductsItem: Codable, Hashable, Sendable {
    /// Product ID into which the item renews.
    public let renewIntoProductId: String?
    /// Path or identifier for the renewing product.
    public let renewIntoPath: String?
    /// Price for the renewing product.
    public let renewIntoPrice: Float?
    /// Period for the renewing product (e.g., Weekly, Monthly).
    public let renewIntoPeriod: String?
    /// Level or tier for the renewal.
    public let renewIntoLevel: Int?
    /// Interval count for the renewal (e.g., "2" months).
    public let renewIntoIntervalCount: String?
    /// Upcoming product name or handle after renewal.
    public let renewIntoUpcomingProduct: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        renewIntoProductId: String? = nil,
        renewIntoPath: String? = nil,
        renewIntoPrice: Float? = nil,
        renewIntoPeriod: String? = nil,
        renewIntoLevel: Int? = nil,
        renewIntoIntervalCount: String? = nil,
        renewIntoUpcomingProduct: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.renewIntoProductId = renewIntoProductId
        self.renewIntoPath = renewIntoPath
        self.renewIntoPrice = renewIntoPrice
        self.renewIntoPeriod = renewIntoPeriod
        self.renewIntoLevel = renewIntoLevel
        self.renewIntoIntervalCount = renewIntoIntervalCount
        self.renewIntoUpcomingProduct = renewIntoUpcomingProduct
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.renewIntoProductId = try container.decodeIfPresent(String.self, forKey: .renewIntoProductId)
        self.renewIntoPath = try container.decodeIfPresent(String.self, forKey: .renewIntoPath)
        self.renewIntoPrice = try container.decodeIfPresent(Float.self, forKey: .renewIntoPrice)
        self.renewIntoPeriod = try container.decodeIfPresent(String.self, forKey: .renewIntoPeriod)
        self.renewIntoLevel = try container.decodeIfPresent(Int.self, forKey: .renewIntoLevel)
        self.renewIntoIntervalCount = try container.decodeIfPresent(String.self, forKey: .renewIntoIntervalCount)
        self.renewIntoUpcomingProduct = try container.decodeIfPresent(String.self, forKey: .renewIntoUpcomingProduct)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.renewIntoProductId, forKey: .renewIntoProductId)
        try container.encodeIfPresent(self.renewIntoPath, forKey: .renewIntoPath)
        try container.encodeIfPresent(self.renewIntoPrice, forKey: .renewIntoPrice)
        try container.encodeIfPresent(self.renewIntoPeriod, forKey: .renewIntoPeriod)
        try container.encodeIfPresent(self.renewIntoLevel, forKey: .renewIntoLevel)
        try container.encodeIfPresent(self.renewIntoIntervalCount, forKey: .renewIntoIntervalCount)
        try container.encodeIfPresent(self.renewIntoUpcomingProduct, forKey: .renewIntoUpcomingProduct)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case renewIntoProductId
        case renewIntoPath
        case renewIntoPrice
        case renewIntoPeriod
        case renewIntoLevel
        case renewIntoIntervalCount
        case renewIntoUpcomingProduct
    }
}