import Foundation

/// Recipient details.
public struct SubscriptionEntriesResponseRecipient: Codable, Hashable, Sendable {
    /// Recipient's first name.
    public let first: String?
    /// Recipient's last name.
    public let last: String?
    /// Recipient's email address.
    public let email: String?
    /// Company name associated with the recipient.
    public let company: Nullable<String>?
    /// Recipient's phone number.
    public let phone: String?
    /// Whether the recipient is subscribed to updates.
    public let subscribed: Bool?
    /// Account identifier associated with the recipient.
    public let account: String?
    /// Address details of the recipient.
    public let address: SubscriptionEntriesResponseRecipientAddress?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        first: String? = nil,
        last: String? = nil,
        email: String? = nil,
        company: Nullable<String>? = nil,
        phone: String? = nil,
        subscribed: Bool? = nil,
        account: String? = nil,
        address: SubscriptionEntriesResponseRecipientAddress? = nil,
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
        self.company = try container.decodeNullableIfPresent(String.self, forKey: .company)
        self.phone = try container.decodeIfPresent(String.self, forKey: .phone)
        self.subscribed = try container.decodeIfPresent(Bool.self, forKey: .subscribed)
        self.account = try container.decodeIfPresent(String.self, forKey: .account)
        self.address = try container.decodeIfPresent(SubscriptionEntriesResponseRecipientAddress.self, forKey: .address)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.first, forKey: .first)
        try container.encodeIfPresent(self.last, forKey: .last)
        try container.encodeIfPresent(self.email, forKey: .email)
        try container.encodeNullableIfPresent(self.company, forKey: .company)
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