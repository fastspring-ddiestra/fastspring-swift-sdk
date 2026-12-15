import Foundation

public struct TransferSubscriptionsRequestTargetAccountAccount: Codable, Hashable, Sendable {
    /// First name of the target account owner.
    public let firstName: String?
    /// Last name of the target account owner.
    public let lastName: String?
    /// Company name for the target account owner.
    public let company: String?
    /// Phone number for the target account owner.
    public let phone: String?
    /// Spoken language for the account owner (<a href="https://en.wikipedia.org/wiki/List_of_ISO_639_language_codes">two-letter language code - ISO 639</a>).
    public let language: String?
    public let address: TransferSubscriptionsRequestTargetAccountAccountAddress
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        firstName: String? = nil,
        lastName: String? = nil,
        company: String? = nil,
        phone: String? = nil,
        language: String? = nil,
        address: TransferSubscriptionsRequestTargetAccountAccountAddress,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.firstName = firstName
        self.lastName = lastName
        self.company = company
        self.phone = phone
        self.language = language
        self.address = address
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.firstName = try container.decodeIfPresent(String.self, forKey: .firstName)
        self.lastName = try container.decodeIfPresent(String.self, forKey: .lastName)
        self.company = try container.decodeIfPresent(String.self, forKey: .company)
        self.phone = try container.decodeIfPresent(String.self, forKey: .phone)
        self.language = try container.decodeIfPresent(String.self, forKey: .language)
        self.address = try container.decode(TransferSubscriptionsRequestTargetAccountAccountAddress.self, forKey: .address)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.firstName, forKey: .firstName)
        try container.encodeIfPresent(self.lastName, forKey: .lastName)
        try container.encodeIfPresent(self.company, forKey: .company)
        try container.encodeIfPresent(self.phone, forKey: .phone)
        try container.encodeIfPresent(self.language, forKey: .language)
        try container.encode(self.address, forKey: .address)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case firstName
        case lastName
        case company
        case phone
        case language
        case address
    }
}