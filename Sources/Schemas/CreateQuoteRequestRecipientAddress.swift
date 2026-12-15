import Foundation

/// Address of the quote recipient.
public struct CreateQuoteRequestRecipientAddress: Codable, Hashable, Sendable {
    /// First line of the address.
    public let addressLine1: String?
    /// Second line of the address, if any.
    public let addressLine2: Nullable<String>?
    /// City or municipality.
    public let city: String?
    /// 2-letter country code.
    public let country: String
    /// Postal or ZIP code.
    public let postalCode: String
    /// State, province, or region.
    public let region: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        addressLine1: String? = nil,
        addressLine2: Nullable<String>? = nil,
        city: String? = nil,
        country: String,
        postalCode: String,
        region: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.addressLine1 = addressLine1
        self.addressLine2 = addressLine2
        self.city = city
        self.country = country
        self.postalCode = postalCode
        self.region = region
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.addressLine1 = try container.decodeIfPresent(String.self, forKey: .addressLine1)
        self.addressLine2 = try container.decodeNullableIfPresent(String.self, forKey: .addressLine2)
        self.city = try container.decodeIfPresent(String.self, forKey: .city)
        self.country = try container.decode(String.self, forKey: .country)
        self.postalCode = try container.decode(String.self, forKey: .postalCode)
        self.region = try container.decodeIfPresent(String.self, forKey: .region)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.addressLine1, forKey: .addressLine1)
        try container.encodeNullableIfPresent(self.addressLine2, forKey: .addressLine2)
        try container.encodeIfPresent(self.city, forKey: .city)
        try container.encode(self.country, forKey: .country)
        try container.encode(self.postalCode, forKey: .postalCode)
        try container.encodeIfPresent(self.region, forKey: .region)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case addressLine1
        case addressLine2
        case city
        case country
        case postalCode
        case region
    }
}