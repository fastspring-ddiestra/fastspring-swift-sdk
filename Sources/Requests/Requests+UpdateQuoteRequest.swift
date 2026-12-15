import Foundation

extension Requests {
    public struct UpdateQuoteRequest: Codable, Hashable, Sendable {
        /// Currency code used in the quote.
        public let currency: String
        /// Number of days until the quote expires.
        public let expirationDateDays: Int
        /// Defines when the quote is fulfilled (e.g., ON_PAYMENT).
        public let fulfillmentTerm: UpdateQuoteRequestFulfillmentTerm
        /// Array of items included in the quote.
        /// **Note:** `PUT /quotes/{quote_id}` replaces the entire `items` array. Resend each item's complete `attributes` object on every update, or any attributes not included will be removed.
        public let items: [UpdateQuoteRequestItemsItem]
        /// The name or label associated with the quote.
        public let name: String
        /// Recipient (contact) information for the quote.
        public let recipient: UpdateQuoteRequestRecipient
        /// Address of the quote recipient.
        public let recipientAddress: UpdateQuoteRequestRecipientAddress
        /// Coupon code applied to the quote, if any.
        public let coupon: Nullable<String>?
        /// Additional notes for the quote.
        public let notes: String?
        /// Number of days for net payment terms.
        public let netTermsDays: Int?
        /// Current status of the quote.
        public let status: UpdateQuoteRequestStatus?
        /// Array of tag objects attached to the quote.
        public let tags: [UpdateQuoteRequestTagsItem]?
        /// Tax ID associated with the quote, if any.
        public let taxId: Nullable<String>?
        /// Source from which the quote was generated (e.g., MANAGER).
        public let source: String?
        /// IP address from which the quote was created or updated.
        public let sourceIp: String?
        /// Identifier for the invoice associated with this quote, if any.
        public let invoiceId: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            currency: String,
            expirationDateDays: Int,
            fulfillmentTerm: UpdateQuoteRequestFulfillmentTerm,
            items: [UpdateQuoteRequestItemsItem],
            name: String,
            recipient: UpdateQuoteRequestRecipient,
            recipientAddress: UpdateQuoteRequestRecipientAddress,
            coupon: Nullable<String>? = nil,
            notes: String? = nil,
            netTermsDays: Int? = nil,
            status: UpdateQuoteRequestStatus? = nil,
            tags: [UpdateQuoteRequestTagsItem]? = nil,
            taxId: Nullable<String>? = nil,
            source: String? = nil,
            sourceIp: String? = nil,
            invoiceId: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.currency = currency
            self.expirationDateDays = expirationDateDays
            self.fulfillmentTerm = fulfillmentTerm
            self.items = items
            self.name = name
            self.recipient = recipient
            self.recipientAddress = recipientAddress
            self.coupon = coupon
            self.notes = notes
            self.netTermsDays = netTermsDays
            self.status = status
            self.tags = tags
            self.taxId = taxId
            self.source = source
            self.sourceIp = sourceIp
            self.invoiceId = invoiceId
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.currency = try container.decode(String.self, forKey: .currency)
            self.expirationDateDays = try container.decode(Int.self, forKey: .expirationDateDays)
            self.fulfillmentTerm = try container.decode(UpdateQuoteRequestFulfillmentTerm.self, forKey: .fulfillmentTerm)
            self.items = try container.decode([UpdateQuoteRequestItemsItem].self, forKey: .items)
            self.name = try container.decode(String.self, forKey: .name)
            self.recipient = try container.decode(UpdateQuoteRequestRecipient.self, forKey: .recipient)
            self.recipientAddress = try container.decode(UpdateQuoteRequestRecipientAddress.self, forKey: .recipientAddress)
            self.coupon = try container.decodeNullableIfPresent(String.self, forKey: .coupon)
            self.notes = try container.decodeIfPresent(String.self, forKey: .notes)
            self.netTermsDays = try container.decodeIfPresent(Int.self, forKey: .netTermsDays)
            self.status = try container.decodeIfPresent(UpdateQuoteRequestStatus.self, forKey: .status)
            self.tags = try container.decodeIfPresent([UpdateQuoteRequestTagsItem].self, forKey: .tags)
            self.taxId = try container.decodeNullableIfPresent(String.self, forKey: .taxId)
            self.source = try container.decodeIfPresent(String.self, forKey: .source)
            self.sourceIp = try container.decodeIfPresent(String.self, forKey: .sourceIp)
            self.invoiceId = try container.decodeIfPresent(String.self, forKey: .invoiceId)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.currency, forKey: .currency)
            try container.encode(self.expirationDateDays, forKey: .expirationDateDays)
            try container.encode(self.fulfillmentTerm, forKey: .fulfillmentTerm)
            try container.encode(self.items, forKey: .items)
            try container.encode(self.name, forKey: .name)
            try container.encode(self.recipient, forKey: .recipient)
            try container.encode(self.recipientAddress, forKey: .recipientAddress)
            try container.encodeNullableIfPresent(self.coupon, forKey: .coupon)
            try container.encodeIfPresent(self.notes, forKey: .notes)
            try container.encodeIfPresent(self.netTermsDays, forKey: .netTermsDays)
            try container.encodeIfPresent(self.status, forKey: .status)
            try container.encodeIfPresent(self.tags, forKey: .tags)
            try container.encodeNullableIfPresent(self.taxId, forKey: .taxId)
            try container.encodeIfPresent(self.source, forKey: .source)
            try container.encodeIfPresent(self.sourceIp, forKey: .sourceIp)
            try container.encodeIfPresent(self.invoiceId, forKey: .invoiceId)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case currency
            case expirationDateDays
            case fulfillmentTerm
            case items
            case name
            case recipient
            case recipientAddress
            case coupon
            case notes
            case netTermsDays
            case status
            case tags
            case taxId
            case source
            case sourceIp = "sourceIP"
            case invoiceId
        }
    }
}