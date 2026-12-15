import Foundation

/// Billing address of the customer.
public struct SubscriptionEntriesResponseItemOrderAddress: Codable, Hashable, Sendable {
    /// City of the address.
    public let city: String?
    /// State or region code.
    public let regionCode: String?
    /// Display name of the state or region.
    public let regionDisplay: String?
    /// Region name.
    public let region: String?
    /// Postal or ZIP code.
    public let postalCode: String?
    /// Country code in ISO 3166-1 alpha-2 format.
    public let country: String?
    /// Display format of the complete address.
    public let display: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        city: String? = nil,
        regionCode: String? = nil,
        regionDisplay: String? = nil,
        region: String? = nil,
        postalCode: String? = nil,
        country: String? = nil,
        display: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.city = city
        self.regionCode = regionCode
        self.regionDisplay = regionDisplay
        self.region = region
        self.postalCode = postalCode
        self.country = country
        self.display = display
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.city = try container.decodeIfPresent(String.self, forKey: .city)
        self.regionCode = try container.decodeIfPresent(String.self, forKey: .regionCode)
        self.regionDisplay = try container.decodeIfPresent(String.self, forKey: .regionDisplay)
        self.region = try container.decodeIfPresent(String.self, forKey: .region)
        self.postalCode = try container.decodeIfPresent(String.self, forKey: .postalCode)
        self.country = try container.decodeIfPresent(String.self, forKey: .country)
        self.display = try container.decodeIfPresent(String.self, forKey: .display)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.city, forKey: .city)
        try container.encodeIfPresent(self.regionCode, forKey: .regionCode)
        try container.encodeIfPresent(self.regionDisplay, forKey: .regionDisplay)
        try container.encodeIfPresent(self.region, forKey: .region)
        try container.encodeIfPresent(self.postalCode, forKey: .postalCode)
        try container.encodeIfPresent(self.country, forKey: .country)
        try container.encodeIfPresent(self.display, forKey: .display)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case city
        case regionCode
        case regionDisplay
        case region
        case postalCode
        case country
        case display
    }
}