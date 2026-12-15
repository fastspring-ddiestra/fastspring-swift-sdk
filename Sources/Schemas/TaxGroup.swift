import Foundation

public struct TaxGroup: Codable, Hashable, Sendable {
    /// ISO 3166-1 alpha-2 country code.
    public let country: String
    /// ISO 4217 currency code for prices and taxes in this group.
    public let currency: String
    /// Optional group-level postal/ZIP code.
    public let zip: String?
    public let items: [TaxGroupItem]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        country: String,
        currency: String,
        zip: String? = nil,
        items: [TaxGroupItem],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.country = country
        self.currency = currency
        self.zip = zip
        self.items = items
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.country = try container.decode(String.self, forKey: .country)
        self.currency = try container.decode(String.self, forKey: .currency)
        self.zip = try container.decodeIfPresent(String.self, forKey: .zip)
        self.items = try container.decode([TaxGroupItem].self, forKey: .items)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.country, forKey: .country)
        try container.encode(self.currency, forKey: .currency)
        try container.encodeIfPresent(self.zip, forKey: .zip)
        try container.encode(self.items, forKey: .items)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case country
        case currency
        case zip
        case items
    }
}