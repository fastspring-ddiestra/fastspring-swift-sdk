import Foundation

/// Recipient information for the quote.
public struct ListAllQuotesResponseEmbeddedQuotesItemRecipient: Codable, Hashable, Sendable {
    /// Recipient's company name, if any.
    public let company: Nullable<String>?
    /// Recipient's email address.
    public let email: String?
    /// Recipient's first name.
    public let first: String?
    /// Recipient's last name.
    public let last: String?
    /// Recipient's phone number.
    public let phone: String?
    /// Unique user ID for the recipient, if any.
    public let userId: Nullable<String>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        company: Nullable<String>? = nil,
        email: String? = nil,
        first: String? = nil,
        last: String? = nil,
        phone: String? = nil,
        userId: Nullable<String>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.company = company
        self.email = email
        self.first = first
        self.last = last
        self.phone = phone
        self.userId = userId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.company = try container.decodeNullableIfPresent(String.self, forKey: .company)
        self.email = try container.decodeIfPresent(String.self, forKey: .email)
        self.first = try container.decodeIfPresent(String.self, forKey: .first)
        self.last = try container.decodeIfPresent(String.self, forKey: .last)
        self.phone = try container.decodeIfPresent(String.self, forKey: .phone)
        self.userId = try container.decodeNullableIfPresent(String.self, forKey: .userId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeNullableIfPresent(self.company, forKey: .company)
        try container.encodeIfPresent(self.email, forKey: .email)
        try container.encodeIfPresent(self.first, forKey: .first)
        try container.encodeIfPresent(self.last, forKey: .last)
        try container.encodeIfPresent(self.phone, forKey: .phone)
        try container.encodeNullableIfPresent(self.userId, forKey: .userId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case company
        case email
        case first
        case last
        case phone
        case userId
    }
}