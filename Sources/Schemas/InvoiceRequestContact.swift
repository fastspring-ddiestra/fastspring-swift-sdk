import Foundation

public struct InvoiceRequestContact: Codable, Hashable, Sendable {
    /// Email address of the contact.
    public let email: String
    /// First name of the contact.
    public let firstName: String
    /// Last name of the contact.
    public let lastName: String
    /// Contact phone number.
    public let phoneNumber: String?
    /// Company name associated with the contact.
    public let companyName: String?
    /// Website URL associated with the contact or company.
    public let website: String?
    /// Optional full name if formatted manually.
    public let fullName: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        email: String,
        firstName: String,
        lastName: String,
        phoneNumber: String? = nil,
        companyName: String? = nil,
        website: String? = nil,
        fullName: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.email = email
        self.firstName = firstName
        self.lastName = lastName
        self.phoneNumber = phoneNumber
        self.companyName = companyName
        self.website = website
        self.fullName = fullName
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.email = try container.decode(String.self, forKey: .email)
        self.firstName = try container.decode(String.self, forKey: .firstName)
        self.lastName = try container.decode(String.self, forKey: .lastName)
        self.phoneNumber = try container.decodeIfPresent(String.self, forKey: .phoneNumber)
        self.companyName = try container.decodeIfPresent(String.self, forKey: .companyName)
        self.website = try container.decodeIfPresent(String.self, forKey: .website)
        self.fullName = try container.decodeIfPresent(String.self, forKey: .fullName)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.email, forKey: .email)
        try container.encode(self.firstName, forKey: .firstName)
        try container.encode(self.lastName, forKey: .lastName)
        try container.encodeIfPresent(self.phoneNumber, forKey: .phoneNumber)
        try container.encodeIfPresent(self.companyName, forKey: .companyName)
        try container.encodeIfPresent(self.website, forKey: .website)
        try container.encodeIfPresent(self.fullName, forKey: .fullName)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case email
        case firstName
        case lastName
        case phoneNumber
        case companyName
        case website
        case fullName
    }
}