import Foundation

extension Requests {
    public struct CreateQuoteRequest: Codable, Hashable, Sendable {
        /// Array of items included in the quote.
        public let items: [CreateQuoteRequestItemsItem]
        /// The name or label associated with the quote.
        public let name: String
        /// Recipient (contact) information for the quote.
        public let recipient: CreateQuoteRequestRecipient
        /// Address of the quote recipient.
        public let recipientAddress: CreateQuoteRequestRecipientAddress
        /// Coupon code applied to the quote, if any.
        public let coupon: Nullable<String>?
        /// Currency code used in the quote.
        public let currency: String?
        /// Number of days until the quote expires.
        public let expirationDateDays: Int?
        /// Defines when the quote is fulfilled (e.g., ON_PAYMENT).
        public let fulfillmentTerm: CreateQuoteRequestFulfillmentTerm?
        /// Additional notes for the quote.
        public let notes: String?
        /// Number of days for net payment terms.
        public let netTermsDays: Int?
        /// Array of tag objects attached to the quote.
        public let tags: [CreateQuoteRequestTagsItem]?
        /// Tax ID associated with the quote, if any.
        public let taxId: Nullable<String>?
        /// Source from which the quote was generated (e.g., MANAGER).
        public let source: String?
        /// IP address from which the quote was created or updated.
        public let sourceIp: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            items: [CreateQuoteRequestItemsItem],
            name: String,
            recipient: CreateQuoteRequestRecipient,
            recipientAddress: CreateQuoteRequestRecipientAddress,
            coupon: Nullable<String>? = nil,
            currency: String? = nil,
            expirationDateDays: Int? = nil,
            fulfillmentTerm: CreateQuoteRequestFulfillmentTerm? = nil,
            notes: String? = nil,
            netTermsDays: Int? = nil,
            tags: [CreateQuoteRequestTagsItem]? = nil,
            taxId: Nullable<String>? = nil,
            source: String? = nil,
            sourceIp: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.items = items
            self.name = name
            self.recipient = recipient
            self.recipientAddress = recipientAddress
            self.coupon = coupon
            self.currency = currency
            self.expirationDateDays = expirationDateDays
            self.fulfillmentTerm = fulfillmentTerm
            self.notes = notes
            self.netTermsDays = netTermsDays
            self.tags = tags
            self.taxId = taxId
            self.source = source
            self.sourceIp = sourceIp
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.items = try container.decode([CreateQuoteRequestItemsItem].self, forKey: .items)
            self.name = try container.decode(String.self, forKey: .name)
            self.recipient = try container.decode(CreateQuoteRequestRecipient.self, forKey: .recipient)
            self.recipientAddress = try container.decode(CreateQuoteRequestRecipientAddress.self, forKey: .recipientAddress)
            self.coupon = try container.decodeNullableIfPresent(String.self, forKey: .coupon)
            self.currency = try container.decodeIfPresent(String.self, forKey: .currency)
            self.expirationDateDays = try container.decodeIfPresent(Int.self, forKey: .expirationDateDays)
            self.fulfillmentTerm = try container.decodeIfPresent(CreateQuoteRequestFulfillmentTerm.self, forKey: .fulfillmentTerm)
            self.notes = try container.decodeIfPresent(String.self, forKey: .notes)
            self.netTermsDays = try container.decodeIfPresent(Int.self, forKey: .netTermsDays)
            self.tags = try container.decodeIfPresent([CreateQuoteRequestTagsItem].self, forKey: .tags)
            self.taxId = try container.decodeNullableIfPresent(String.self, forKey: .taxId)
            self.source = try container.decodeIfPresent(String.self, forKey: .source)
            self.sourceIp = try container.decodeIfPresent(String.self, forKey: .sourceIp)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.items, forKey: .items)
            try container.encode(self.name, forKey: .name)
            try container.encode(self.recipient, forKey: .recipient)
            try container.encode(self.recipientAddress, forKey: .recipientAddress)
            try container.encodeNullableIfPresent(self.coupon, forKey: .coupon)
            try container.encodeIfPresent(self.currency, forKey: .currency)
            try container.encodeIfPresent(self.expirationDateDays, forKey: .expirationDateDays)
            try container.encodeIfPresent(self.fulfillmentTerm, forKey: .fulfillmentTerm)
            try container.encodeIfPresent(self.notes, forKey: .notes)
            try container.encodeIfPresent(self.netTermsDays, forKey: .netTermsDays)
            try container.encodeIfPresent(self.tags, forKey: .tags)
            try container.encodeNullableIfPresent(self.taxId, forKey: .taxId)
            try container.encodeIfPresent(self.source, forKey: .source)
            try container.encodeIfPresent(self.sourceIp, forKey: .sourceIp)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case items
            case name
            case recipient
            case recipientAddress
            case coupon
            case currency
            case expirationDateDays
            case fulfillmentTerm
            case notes
            case netTermsDays
            case tags
            case taxId
            case source
            case sourceIp = "sourceIP"
        }
    }
}