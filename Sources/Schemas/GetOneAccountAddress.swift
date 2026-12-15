import Foundation

public struct GetOneAccountAddress: Codable, Hashable, Sendable {
    /// Address line 1 (e.g., street, PO box, or company name).
    public let addressLine1: String?
    /// Address line 2 (e.g., apartment, suite, unit, or building).
    public let addressLine2: String?
    /// City, district, suburb, town, or village.
    public let city: String?
    /// Region code (<a href="https://en.wikipedia.org/wiki/ISO_3166-2">ISO 3166-2</a>).
    public let region: String?
    /// Custom region or state/province value when not covered by the standard region code.
    public let regionCustom: String?
    /// ZIP or postal code.
    public let postalCode: String?
    /// Company or account name.
    public let company: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        addressLine1: String? = nil,
        addressLine2: String? = nil,
        city: String? = nil,
        region: String? = nil,
        regionCustom: String? = nil,
        postalCode: String? = nil,
        company: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.addressLine1 = addressLine1
        self.addressLine2 = addressLine2
        self.city = city
        self.region = region
        self.regionCustom = regionCustom
        self.postalCode = postalCode
        self.company = company
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.addressLine1 = try container.decodeIfPresent(String.self, forKey: .addressLine1)
        self.addressLine2 = try container.decodeIfPresent(String.self, forKey: .addressLine2)
        self.city = try container.decodeIfPresent(String.self, forKey: .city)
        self.region = try container.decodeIfPresent(String.self, forKey: .region)
        self.regionCustom = try container.decodeIfPresent(String.self, forKey: .regionCustom)
        self.postalCode = try container.decodeIfPresent(String.self, forKey: .postalCode)
        self.company = try container.decodeIfPresent(String.self, forKey: .company)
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
        try container.encodeIfPresent(self.postalCode, forKey: .postalCode)
        try container.encodeIfPresent(self.company, forKey: .company)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case addressLine1
        case addressLine2
        case city
        case region
        case regionCustom
        case postalCode
        case company
    }
}