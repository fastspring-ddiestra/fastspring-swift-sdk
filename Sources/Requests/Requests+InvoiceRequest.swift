import Foundation

extension Requests {
    public struct InvoiceRequest: Codable, Hashable, Sendable {
        /// ISO 4217 currency code used for the invoice.
        public let currencyCode: String
        /// Language/locale code for the invoice.
        public let languageCode: String?
        /// Whether to auto-convert the currency based on the buyer’s location.
        public let autoConvertPaymentCurrency: Bool?
        /// Billing and delivery contact details for the invoice.
        public let contacts: [InvoiceRequestContactsItem]
        /// When the invoice is due (ISO 8601 format).
        public let dueDate: Date?
        /// Optional non-structured note for internal or customer use.
        public let invoiceNote: String?
        /// Line items (products/services) included in the invoice.
        public let invoiceItems: [InvoiceRequestInvoiceItemsItem]
        /// Payment method to use. Common values include CARD, PAYPAL, WIRE, ACH. Refer to FastSpring dashboard for the full list of supported methods.
        public let paymentMethod: String
        /// Mode used to create the invoice (test or live).
        public let mode: InvoiceRequestMode
        /// Stringified JSON object of key-value pairs to attach as metadata to this invoice. Values may be strings or arrays of strings. Must be serialized as a JSON string (not a nested object). Stored on the invoice and returned in both POST and GET responses.
        public let tagsJson: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            currencyCode: String,
            languageCode: String? = nil,
            autoConvertPaymentCurrency: Bool? = nil,
            contacts: [InvoiceRequestContactsItem],
            dueDate: Date? = nil,
            invoiceNote: String? = nil,
            invoiceItems: [InvoiceRequestInvoiceItemsItem],
            paymentMethod: String,
            mode: InvoiceRequestMode,
            tagsJson: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.currencyCode = currencyCode
            self.languageCode = languageCode
            self.autoConvertPaymentCurrency = autoConvertPaymentCurrency
            self.contacts = contacts
            self.dueDate = dueDate
            self.invoiceNote = invoiceNote
            self.invoiceItems = invoiceItems
            self.paymentMethod = paymentMethod
            self.mode = mode
            self.tagsJson = tagsJson
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.currencyCode = try container.decode(String.self, forKey: .currencyCode)
            self.languageCode = try container.decodeIfPresent(String.self, forKey: .languageCode)
            self.autoConvertPaymentCurrency = try container.decodeIfPresent(Bool.self, forKey: .autoConvertPaymentCurrency)
            self.contacts = try container.decode([InvoiceRequestContactsItem].self, forKey: .contacts)
            self.dueDate = try container.decodeIfPresent(Date.self, forKey: .dueDate)
            self.invoiceNote = try container.decodeIfPresent(String.self, forKey: .invoiceNote)
            self.invoiceItems = try container.decode([InvoiceRequestInvoiceItemsItem].self, forKey: .invoiceItems)
            self.paymentMethod = try container.decode(String.self, forKey: .paymentMethod)
            self.mode = try container.decode(InvoiceRequestMode.self, forKey: .mode)
            self.tagsJson = try container.decodeIfPresent(String.self, forKey: .tagsJson)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.currencyCode, forKey: .currencyCode)
            try container.encodeIfPresent(self.languageCode, forKey: .languageCode)
            try container.encodeIfPresent(self.autoConvertPaymentCurrency, forKey: .autoConvertPaymentCurrency)
            try container.encode(self.contacts, forKey: .contacts)
            try container.encodeIfPresent(self.dueDate, forKey: .dueDate)
            try container.encodeIfPresent(self.invoiceNote, forKey: .invoiceNote)
            try container.encode(self.invoiceItems, forKey: .invoiceItems)
            try container.encode(self.paymentMethod, forKey: .paymentMethod)
            try container.encode(self.mode, forKey: .mode)
            try container.encodeIfPresent(self.tagsJson, forKey: .tagsJson)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case currencyCode
            case languageCode
            case autoConvertPaymentCurrency
            case contacts
            case dueDate
            case invoiceNote
            case invoiceItems
            case paymentMethod
            case mode
            case tagsJson
        }
    }
}