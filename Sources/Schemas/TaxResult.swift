import Foundation

/// Preview output for a single region (country + currency).
public struct TaxResult: Codable, Hashable, Sendable {
    /// ISO 3166-1 alpha-2 country code for this result group.
    public let country: String?
    /// ISO 4217 currency code used for amounts in this group.
    public let currency: String?
    /// Group-level postal/ZIP code (if provided in the request).
    public let zip: String?
    /// Number of items evaluated in this group (pre-pagination).
    public let totalGroupItems: Int?
    /// One entry per requested item (aligned to the input order within the group).
    public let items: [TaxResultItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        country: String? = nil,
        currency: String? = nil,
        zip: String? = nil,
        totalGroupItems: Int? = nil,
        items: [TaxResultItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.country = country
        self.currency = currency
        self.zip = zip
        self.totalGroupItems = totalGroupItems
        self.items = items
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.country = try container.decodeIfPresent(String.self, forKey: .country)
        self.currency = try container.decodeIfPresent(String.self, forKey: .currency)
        self.zip = try container.decodeIfPresent(String.self, forKey: .zip)
        self.totalGroupItems = try container.decodeIfPresent(Int.self, forKey: .totalGroupItems)
        self.items = try container.decodeIfPresent([TaxResultItem].self, forKey: .items)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.country, forKey: .country)
        try container.encodeIfPresent(self.currency, forKey: .currency)
        try container.encodeIfPresent(self.zip, forKey: .zip)
        try container.encodeIfPresent(self.totalGroupItems, forKey: .totalGroupItems)
        try container.encodeIfPresent(self.items, forKey: .items)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case country
        case currency
        case zip
        case totalGroupItems
        case items
    }
}