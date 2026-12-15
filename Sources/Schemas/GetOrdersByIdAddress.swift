import Foundation

/// Address information associated with the order.
public struct GetOrdersByIdAddress: Codable, Hashable, Sendable {
    /// City, district, suburb, town, or village.
    public let city: String?
    /// Two-letter ISO code of the US state.
    public let regionCode: String?
    /// State or region, formatted for display.
    public let regionDisplay: String?
    /// State or region.
    public let region: String?
    /// ZIP or postal code.
    public let postalCode: String?
    /// Two-letter country code.
    public let country: String?
    /// String of address information formatted for display.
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