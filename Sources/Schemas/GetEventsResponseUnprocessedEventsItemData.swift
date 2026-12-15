import Foundation

/// Detailed data associated with the event.
public struct GetEventsResponseUnprocessedEventsItemData: Codable, Hashable, Sendable {
    /// Identifier associated with the event.
    public let id: String?
    /// Account identifier for the event.
    public let account: String?
    /// Contact details for the event.
    public let contact: GetEventsResponseUnprocessedEventsItemDataContact?
    /// Address details associated with the account.
    public let address: GetEventsResponseUnprocessedEventsItemDataAddress?
    /// Two-letter language code (<a href="https://en.wikipedia.org/wiki/List_of_ISO_639_language_codes">ISO 639</a>).
    public let language: String?
    /// Two-letter country code (<a href="https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2">ISO 3166-1 alpha-2</a>).
    public let country: String?
    public let lookup: GetEventsResponseUnprocessedEventsItemDataLookup?
    /// FastSpring account URL.
    public let url: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        account: String? = nil,
        contact: GetEventsResponseUnprocessedEventsItemDataContact? = nil,
        address: GetEventsResponseUnprocessedEventsItemDataAddress? = nil,
        language: String? = nil,
        country: String? = nil,
        lookup: GetEventsResponseUnprocessedEventsItemDataLookup? = nil,
        url: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.account = account
        self.contact = contact
        self.address = address
        self.language = language
        self.country = country
        self.lookup = lookup
        self.url = url
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.account = try container.decodeIfPresent(String.self, forKey: .account)
        self.contact = try container.decodeIfPresent(GetEventsResponseUnprocessedEventsItemDataContact.self, forKey: .contact)
        self.address = try container.decodeIfPresent(GetEventsResponseUnprocessedEventsItemDataAddress.self, forKey: .address)
        self.language = try container.decodeIfPresent(String.self, forKey: .language)
        self.country = try container.decodeIfPresent(String.self, forKey: .country)
        self.lookup = try container.decodeIfPresent(GetEventsResponseUnprocessedEventsItemDataLookup.self, forKey: .lookup)
        self.url = try container.decodeIfPresent(String.self, forKey: .url)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.account, forKey: .account)
        try container.encodeIfPresent(self.contact, forKey: .contact)
        try container.encodeIfPresent(self.address, forKey: .address)
        try container.encodeIfPresent(self.language, forKey: .language)
        try container.encodeIfPresent(self.country, forKey: .country)
        try container.encodeIfPresent(self.lookup, forKey: .lookup)
        try container.encodeIfPresent(self.url, forKey: .url)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case account
        case contact
        case address
        case language
        case country
        case lookup
        case url
    }
}