import Foundation

public struct GetOrdersByIdCustomer: Codable, Hashable, Sendable {
    /// Customer first name.
    public let first: String?
    /// Customer last name.
    public let last: String?
    /// Customer email address.
    public let email: String?
    /// Customer phone number.
    public let phone: String?
    /// Indicates if customer is subscribed to updates.
    public let subscribed: Bool?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        first: String? = nil,
        last: String? = nil,
        email: String? = nil,
        phone: String? = nil,
        subscribed: Bool? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.first = first
        self.last = last
        self.email = email
        self.phone = phone
        self.subscribed = subscribed
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.first = try container.decodeIfPresent(String.self, forKey: .first)
        self.last = try container.decodeIfPresent(String.self, forKey: .last)
        self.email = try container.decodeIfPresent(String.self, forKey: .email)
        self.phone = try container.decodeIfPresent(String.self, forKey: .phone)
        self.subscribed = try container.decodeIfPresent(Bool.self, forKey: .subscribed)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.first, forKey: .first)
        try container.encodeIfPresent(self.last, forKey: .last)
        try container.encodeIfPresent(self.email, forKey: .email)
        try container.encodeIfPresent(self.phone, forKey: .phone)
        try container.encodeIfPresent(self.subscribed, forKey: .subscribed)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case first
        case last
        case email
        case phone
        case subscribed
    }
}