import Foundation

/// Customer contact details.
public struct ProformaInvoiceResponseContact: Codable, Hashable, Sendable {
    /// Email address of the customer.
    public let email: String?
    /// First name of the customer.
    public let firstName: String?
    /// Phone number of the customer.
    public let phone: String?
    /// Company name of the customer.
    public let company: String?
    /// Customer address.
    public let address: ProformaInvoiceResponseContactAddress?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        email: String? = nil,
        firstName: String? = nil,
        phone: String? = nil,
        company: String? = nil,
        address: ProformaInvoiceResponseContactAddress? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.email = email
        self.firstName = firstName
        self.phone = phone
        self.company = company
        self.address = address
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.email = try container.decodeIfPresent(String.self, forKey: .email)
        self.firstName = try container.decodeIfPresent(String.self, forKey: .firstName)
        self.phone = try container.decodeIfPresent(String.self, forKey: .phone)
        self.company = try container.decodeIfPresent(String.self, forKey: .company)
        self.address = try container.decodeIfPresent(ProformaInvoiceResponseContactAddress.self, forKey: .address)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.email, forKey: .email)
        try container.encodeIfPresent(self.firstName, forKey: .firstName)
        try container.encodeIfPresent(self.phone, forKey: .phone)
        try container.encodeIfPresent(self.company, forKey: .company)
        try container.encodeIfPresent(self.address, forKey: .address)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case email
        case firstName
        case phone
        case company
        case address
    }
}