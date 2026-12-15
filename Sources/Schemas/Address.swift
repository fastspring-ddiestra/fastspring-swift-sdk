import Foundation

/// Address details used for invoice delivery and billing.
public struct Address: Codable, Hashable, Sendable {
    /// Unique identifier for the address.
    public let id: String?
    /// Primary street address.
    public let addressLine1: String?
    /// Secondary street address (e.g., suite or unit).
    public let addressLine2: String?
    /// City or locality.
    public let city: String?
    /// State, province, or region.
    public let region: String?
    /// Postal or ZIP code.
    public let postalCode: String?
    /// Country code in ISO 3166-1 alpha-2 format.
    public let country: String?
    /// Custom region string if region is not standardized.
    public let regionCustom: Nullable<String>?
    /// Optional ID from an external address service.
    public let addressServiceId: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        addressLine1: String? = nil,
        addressLine2: String? = nil,
        city: String? = nil,
        region: String? = nil,
        postalCode: String? = nil,
        country: String? = nil,
        regionCustom: Nullable<String>? = nil,
        addressServiceId: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.addressLine1 = addressLine1
        self.addressLine2 = addressLine2
        self.city = city
        self.region = region
        self.postalCode = postalCode
        self.country = country
        self.regionCustom = regionCustom
        self.addressServiceId = addressServiceId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.addressLine1 = try container.decodeIfPresent(String.self, forKey: .addressLine1)
        self.addressLine2 = try container.decodeIfPresent(String.self, forKey: .addressLine2)
        self.city = try container.decodeIfPresent(String.self, forKey: .city)
        self.region = try container.decodeIfPresent(String.self, forKey: .region)
        self.postalCode = try container.decodeIfPresent(String.self, forKey: .postalCode)
        self.country = try container.decodeIfPresent(String.self, forKey: .country)
        self.regionCustom = try container.decodeNullableIfPresent(String.self, forKey: .regionCustom)
        self.addressServiceId = try container.decodeIfPresent(String.self, forKey: .addressServiceId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.addressLine1, forKey: .addressLine1)
        try container.encodeIfPresent(self.addressLine2, forKey: .addressLine2)
        try container.encodeIfPresent(self.city, forKey: .city)
        try container.encodeIfPresent(self.region, forKey: .region)
        try container.encodeIfPresent(self.postalCode, forKey: .postalCode)
        try container.encodeIfPresent(self.country, forKey: .country)
        try container.encodeNullableIfPresent(self.regionCustom, forKey: .regionCustom)
        try container.encodeIfPresent(self.addressServiceId, forKey: .addressServiceId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case addressLine1
        case addressLine2
        case city
        case region
        case postalCode
        case country
        case regionCustom
        case addressServiceId
    }
}