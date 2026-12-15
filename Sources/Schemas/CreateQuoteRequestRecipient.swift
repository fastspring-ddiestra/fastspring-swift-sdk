import Foundation

/// Recipient (contact) information for the quote.
public struct CreateQuoteRequestRecipient: Codable, Hashable, Sendable {
    /// Recipient's company name, if any.
    public let company: String?
    /// Recipient's email address.
    public let email: String
    /// Recipient's first name.
    public let first: String
    /// Recipient's last name.
    public let last: String
    /// Phone number of the contact, if any.
    public let phone: Nullable<String>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        company: String? = nil,
        email: String,
        first: String,
        last: String,
        phone: Nullable<String>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.company = company
        self.email = email
        self.first = first
        self.last = last
        self.phone = phone
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.company = try container.decodeIfPresent(String.self, forKey: .company)
        self.email = try container.decode(String.self, forKey: .email)
        self.first = try container.decode(String.self, forKey: .first)
        self.last = try container.decode(String.self, forKey: .last)
        self.phone = try container.decodeNullableIfPresent(String.self, forKey: .phone)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.company, forKey: .company)
        try container.encode(self.email, forKey: .email)
        try container.encode(self.first, forKey: .first)
        try container.encode(self.last, forKey: .last)
        try container.encodeNullableIfPresent(self.phone, forKey: .phone)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case company
        case email
        case first
        case last
        case phone
    }
}