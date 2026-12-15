import Foundation

public struct TransferSubscriptionsRequestTargetAccountAccountAddress: Codable, Hashable, Sendable {
    /// Address line 1 (e.g., street, PO box, or company name).
    public let line1: String?
    /// City, district, or suburb for the address.
    public let city: String?
    /// State, province, or region for the address. Some validations are applied for countries like USA, Canada, and Australia.
    public let region: String?
    /// Country code for the address (<a href="https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2">two-letter country code - ISO 3166-1 alpha-2</a>).
    public let country: String?
    /// Postal or ZIP code for the address.
    public let postalCode: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        line1: String? = nil,
        city: String? = nil,
        region: String? = nil,
        country: String? = nil,
        postalCode: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.line1 = line1
        self.city = city
        self.region = region
        self.country = country
        self.postalCode = postalCode
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.line1 = try container.decodeIfPresent(String.self, forKey: .line1)
        self.city = try container.decodeIfPresent(String.self, forKey: .city)
        self.region = try container.decodeIfPresent(String.self, forKey: .region)
        self.country = try container.decodeIfPresent(String.self, forKey: .country)
        self.postalCode = try container.decodeIfPresent(String.self, forKey: .postalCode)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.line1, forKey: .line1)
        try container.encodeIfPresent(self.city, forKey: .city)
        try container.encodeIfPresent(self.region, forKey: .region)
        try container.encodeIfPresent(self.country, forKey: .country)
        try container.encodeIfPresent(self.postalCode, forKey: .postalCode)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case line1
        case city
        case region
        case country
        case postalCode
    }
}