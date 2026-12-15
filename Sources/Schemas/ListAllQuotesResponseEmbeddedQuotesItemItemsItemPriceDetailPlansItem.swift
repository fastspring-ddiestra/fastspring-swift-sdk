import Foundation

public struct ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItem: Codable, Hashable, Sendable {
    /// Plan's product path.
    public let path: String?
    /// Interval name (e.g., month, year).
    public let interval: String?
    /// Number of intervals per billing cycle.
    public let intervalLength: Int?
    /// Detailed price lines for each plan.
    public let prices: [ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        path: String? = nil,
        interval: String? = nil,
        intervalLength: Int? = nil,
        prices: [ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.path = path
        self.interval = interval
        self.intervalLength = intervalLength
        self.prices = prices
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.path = try container.decodeIfPresent(String.self, forKey: .path)
        self.interval = try container.decodeIfPresent(String.self, forKey: .interval)
        self.intervalLength = try container.decodeIfPresent(Int.self, forKey: .intervalLength)
        self.prices = try container.decodeIfPresent([ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItem].self, forKey: .prices)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.path, forKey: .path)
        try container.encodeIfPresent(self.interval, forKey: .interval)
        try container.encodeIfPresent(self.intervalLength, forKey: .intervalLength)
        try container.encodeIfPresent(self.prices, forKey: .prices)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case path
        case interval
        case intervalLength
        case prices
    }
}