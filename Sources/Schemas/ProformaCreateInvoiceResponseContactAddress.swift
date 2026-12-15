import Foundation

/// Customer address.
public struct ProformaCreateInvoiceResponseContactAddress: Codable, Hashable, Sendable {
    /// Account ID of the customer.
    public let accountId: String?
    /// First line of the address.
    public let addressLine1: String?
    /// City of the address.
    public let city: String?
    /// Region or state of the address.
    public let region: String?
    /// Postal code of the address.
    public let postalCode: String?
    /// Country of the address.
    public let country: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        accountId: String? = nil,
        addressLine1: String? = nil,
        city: String? = nil,
        region: String? = nil,
        postalCode: String? = nil,
        country: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.accountId = accountId
        self.addressLine1 = addressLine1
        self.city = city
        self.region = region
        self.postalCode = postalCode
        self.country = country
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.accountId = try container.decodeIfPresent(String.self, forKey: .accountId)
        self.addressLine1 = try container.decodeIfPresent(String.self, forKey: .addressLine1)
        self.city = try container.decodeIfPresent(String.self, forKey: .city)
        self.region = try container.decodeIfPresent(String.self, forKey: .region)
        self.postalCode = try container.decodeIfPresent(String.self, forKey: .postalCode)
        self.country = try container.decodeIfPresent(String.self, forKey: .country)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.accountId, forKey: .accountId)
        try container.encodeIfPresent(self.addressLine1, forKey: .addressLine1)
        try container.encodeIfPresent(self.city, forKey: .city)
        try container.encodeIfPresent(self.region, forKey: .region)
        try container.encodeIfPresent(self.postalCode, forKey: .postalCode)
        try container.encodeIfPresent(self.country, forKey: .country)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case accountId
        case addressLine1
        case city
        case region
        case postalCode
        case country
    }
}