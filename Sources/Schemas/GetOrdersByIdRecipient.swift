import Foundation

public struct GetOrdersByIdRecipient: Codable, Hashable, Sendable {
    /// Recipient first name.
    public let first: String?
    /// Recipient last name.
    public let last: String?
    /// Recipient email address.
    public let email: String?
    /// Recipient associated company.
    public let company: String?
    /// Recipient phone number.
    public let phone: String?
    /// Indicates if customer is subscribed to updates.
    public let subscribed: Bool?
    /// FastSpring-generated customer account ID.
    public let account: String?
    public let address: GetOrdersByIdRecipientAddress?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        first: String? = nil,
        last: String? = nil,
        email: String? = nil,
        company: String? = nil,
        phone: String? = nil,
        subscribed: Bool? = nil,
        account: String? = nil,
        address: GetOrdersByIdRecipientAddress? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.first = first
        self.last = last
        self.email = email
        self.company = company
        self.phone = phone
        self.subscribed = subscribed
        self.account = account
        self.address = address
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.first = try container.decodeIfPresent(String.self, forKey: .first)
        self.last = try container.decodeIfPresent(String.self, forKey: .last)
        self.email = try container.decodeIfPresent(String.self, forKey: .email)
        self.company = try container.decodeIfPresent(String.self, forKey: .company)
        self.phone = try container.decodeIfPresent(String.self, forKey: .phone)
        self.subscribed = try container.decodeIfPresent(Bool.self, forKey: .subscribed)
        self.account = try container.decodeIfPresent(String.self, forKey: .account)
        self.address = try container.decodeIfPresent(GetOrdersByIdRecipientAddress.self, forKey: .address)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.first, forKey: .first)
        try container.encodeIfPresent(self.last, forKey: .last)
        try container.encodeIfPresent(self.email, forKey: .email)
        try container.encodeIfPresent(self.company, forKey: .company)
        try container.encodeIfPresent(self.phone, forKey: .phone)
        try container.encodeIfPresent(self.subscribed, forKey: .subscribed)
        try container.encodeIfPresent(self.account, forKey: .account)
        try container.encodeIfPresent(self.address, forKey: .address)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case first
        case last
        case email
        case company
        case phone
        case subscribed
        case account
        case address
    }
}