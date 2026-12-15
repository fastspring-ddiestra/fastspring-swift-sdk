import Foundation

/// Information about the user who created this quote.
public struct ListAllQuotesResponseEmbeddedQuotesItemCreatedBy: Codable, Hashable, Sendable {
    /// Company name of the creator.
    public let company: String?
    /// Email address of the creator.
    public let email: String?
    /// First name of the creator.
    public let first: String?
    /// Last name of the creator.
    public let last: String?
    /// Phone number of the creator.
    public let phone: Nullable<String>?
    /// Unique user ID associated with the creator, if available.
    public let userId: Nullable<String>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        company: String? = nil,
        email: String? = nil,
        first: String? = nil,
        last: String? = nil,
        phone: Nullable<String>? = nil,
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
        self.company = try container.decodeIfPresent(String.self, forKey: .company)
        self.email = try container.decodeIfPresent(String.self, forKey: .email)
        self.first = try container.decodeIfPresent(String.self, forKey: .first)
        self.last = try container.decodeIfPresent(String.self, forKey: .last)
        self.phone = try container.decodeNullableIfPresent(String.self, forKey: .phone)
        self.userId = try container.decodeNullableIfPresent(String.self, forKey: .userId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.company, forKey: .company)
        try container.encodeIfPresent(self.email, forKey: .email)
        try container.encodeIfPresent(self.first, forKey: .first)
        try container.encodeIfPresent(self.last, forKey: .last)
        try container.encodeNullableIfPresent(self.phone, forKey: .phone)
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