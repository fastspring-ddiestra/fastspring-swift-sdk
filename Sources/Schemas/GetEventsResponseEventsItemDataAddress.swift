import Foundation

/// Address details associated with the account.
public struct GetEventsResponseEventsItemDataAddress: Codable, Hashable, Sendable {
    /// Address line 1 (e.g., street, PO box, or company name).
    public let addressLine1: String?
    /// Address line 2 (e.g., apartment, suite, unit, or building).
    public let addressLine2: String?
    /// City, district, suburb, town, or village.
    public let city: String?
    /// Two-letter country code.
    public let country: String?
    /// ZIP or postal code.
    public let postalCode: String?
    /// Region code (<a href="https://en.wikipedia.org/wiki/ISO_3166-2">ISO 3166-2</a>).
    public let region: String?
    /// Custom region if not in predefined regions.
    public let regionCustom: Nullable<String>?
    /// Company or account name.
    public let company: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        addressLine1: String? = nil,
        addressLine2: String? = nil,
        city: String? = nil,
        country: String? = nil,
        postalCode: String? = nil,
        region: String? = nil,
        regionCustom: Nullable<String>? = nil,
        company: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.addressLine1 = addressLine1
        self.addressLine2 = addressLine2
        self.city = city
        self.country = country
        self.postalCode = postalCode
        self.region = region
        self.regionCustom = regionCustom
        self.company = company
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.addressLine1 = try container.decodeIfPresent(String.self, forKey: .addressLine1)
        self.addressLine2 = try container.decodeIfPresent(String.self, forKey: .addressLine2)
        self.city = try container.decodeIfPresent(String.self, forKey: .city)
        self.country = try container.decodeIfPresent(String.self, forKey: .country)
        self.postalCode = try container.decodeIfPresent(String.self, forKey: .postalCode)
        self.region = try container.decodeIfPresent(String.self, forKey: .region)
        self.regionCustom = try container.decodeNullableIfPresent(String.self, forKey: .regionCustom)
        self.company = try container.decodeIfPresent(String.self, forKey: .company)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.addressLine1, forKey: .addressLine1)
        try container.encodeIfPresent(self.addressLine2, forKey: .addressLine2)
        try container.encodeIfPresent(self.city, forKey: .city)
        try container.encodeIfPresent(self.country, forKey: .country)
        try container.encodeIfPresent(self.postalCode, forKey: .postalCode)
        try container.encodeIfPresent(self.region, forKey: .region)
        try container.encodeNullableIfPresent(self.regionCustom, forKey: .regionCustom)
        try container.encodeIfPresent(self.company, forKey: .company)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case addressLine1
        case addressLine2
        case city
        case country
        case postalCode
        case region
        case regionCustom
        case company
    }
}