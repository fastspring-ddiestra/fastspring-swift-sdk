import Foundation

/// Account holder address information
public struct UpdateOneAccountRequestAddress: Codable, Hashable, Sendable {
    public let addressLine1: String?
    public let addressLine2: String?
    public let city: String?
    /// Region code, for example a US state (TX).
    public let region: String?
    /// Free-text region, for countries without region codes.
    public let regionCustom: String?
    /// Two-letter ISO country code
    public let country: String?
    public let postalCode: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        addressLine1: String? = nil,
        addressLine2: String? = nil,
        city: String? = nil,
        region: String? = nil,
        regionCustom: String? = nil,
        country: String? = nil,
        postalCode: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.addressLine1 = addressLine1
        self.addressLine2 = addressLine2
        self.city = city
        self.region = region
        self.regionCustom = regionCustom
        self.country = country
        self.postalCode = postalCode
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.addressLine1 = try container.decodeIfPresent(String.self, forKey: .addressLine1)
        self.addressLine2 = try container.decodeIfPresent(String.self, forKey: .addressLine2)
        self.city = try container.decodeIfPresent(String.self, forKey: .city)
        self.region = try container.decodeIfPresent(String.self, forKey: .region)
        self.regionCustom = try container.decodeIfPresent(String.self, forKey: .regionCustom)
        self.country = try container.decodeIfPresent(String.self, forKey: .country)
        self.postalCode = try container.decodeIfPresent(String.self, forKey: .postalCode)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.addressLine1, forKey: .addressLine1)
        try container.encodeIfPresent(self.addressLine2, forKey: .addressLine2)
        try container.encodeIfPresent(self.city, forKey: .city)
        try container.encodeIfPresent(self.region, forKey: .region)
        try container.encodeIfPresent(self.regionCustom, forKey: .regionCustom)
        try container.encodeIfPresent(self.country, forKey: .country)
        try container.encodeIfPresent(self.postalCode, forKey: .postalCode)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case addressLine1
        case addressLine2
        case city
        case region
        case regionCustom
        case country
        case postalCode
    }
}