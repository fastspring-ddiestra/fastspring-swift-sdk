import Foundation

extension Requests {
    public struct CreateOneAccountRequest: Codable, Hashable, Sendable {
        public let contact: CreateOneAccountRequestContact
        /// Two-letter language code (<a href="https://en.wikipedia.org/wiki/List_of_ISO_639_language_codes">ISO 639</a>).
        public let language: String?
        /// Two-letter country code (<a href="https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2">ISO 3166-1 alpha-2</a>).
        public let country: String?
        public let lookup: CreateOneAccountRequestLookup?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            contact: CreateOneAccountRequestContact,
            language: String? = nil,
            country: String? = nil,
            lookup: CreateOneAccountRequestLookup? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.contact = contact
            self.language = language
            self.country = country
            self.lookup = lookup
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.contact = try container.decode(CreateOneAccountRequestContact.self, forKey: .contact)
            self.language = try container.decodeIfPresent(String.self, forKey: .language)
            self.country = try container.decodeIfPresent(String.self, forKey: .country)
            self.lookup = try container.decodeIfPresent(CreateOneAccountRequestLookup.self, forKey: .lookup)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.contact, forKey: .contact)
            try container.encodeIfPresent(self.language, forKey: .language)
            try container.encodeIfPresent(self.country, forKey: .country)
            try container.encodeIfPresent(self.lookup, forKey: .lookup)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case contact
            case language
            case country
            case lookup
        }
    }
}