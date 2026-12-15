import Foundation

/// Header details of the proforma invoice.
public struct ProformaCreateInvoiceResponseProformaInvoiceHeader: Codable, Hashable, Sendable {
    /// Currency in which the proforma invoice was generated.
    public let currency: String?
    /// Timezone of the invoice generation.
    public let timezone: String?
    /// Language of the proforma invoice.
    public let language: String?
    /// Message regarding the validity of the invoice.
    public let message: String?
    /// URL of the store logo, if available.
    public let logoUrl: String?
    /// Creation date of the proforma invoice in epoch milliseconds.
    public let proFormaInvoiceCreationDate: Int64?
    /// Creation date of the proforma invoice in human-readable format.
    public let proFormaInvoiceCreationDateDisplay: String?
    /// Creation date of the proforma invoice in ISO 8601 format.
    public let proFormaInvoiceCreationDateDisplayIso8601: String?
    /// Expiration date of the proforma invoice in epoch milliseconds.
    public let proFormaInvoiceExpirationDate: Int64?
    /// Expiration date of the proforma invoice in human-readable format.
    public let proFormaInvoiceExpirationDateDisplay: String?
    /// Expiration date of the proforma invoice in ISO 8601 format.
    public let proFormaInvoiceExpirationDateDisplayIso8601: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        currency: String? = nil,
        timezone: String? = nil,
        language: String? = nil,
        message: String? = nil,
        logoUrl: String? = nil,
        proFormaInvoiceCreationDate: Int64? = nil,
        proFormaInvoiceCreationDateDisplay: String? = nil,
        proFormaInvoiceCreationDateDisplayIso8601: String? = nil,
        proFormaInvoiceExpirationDate: Int64? = nil,
        proFormaInvoiceExpirationDateDisplay: String? = nil,
        proFormaInvoiceExpirationDateDisplayIso8601: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.currency = currency
        self.timezone = timezone
        self.language = language
        self.message = message
        self.logoUrl = logoUrl
        self.proFormaInvoiceCreationDate = proFormaInvoiceCreationDate
        self.proFormaInvoiceCreationDateDisplay = proFormaInvoiceCreationDateDisplay
        self.proFormaInvoiceCreationDateDisplayIso8601 = proFormaInvoiceCreationDateDisplayIso8601
        self.proFormaInvoiceExpirationDate = proFormaInvoiceExpirationDate
        self.proFormaInvoiceExpirationDateDisplay = proFormaInvoiceExpirationDateDisplay
        self.proFormaInvoiceExpirationDateDisplayIso8601 = proFormaInvoiceExpirationDateDisplayIso8601
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.currency = try container.decodeIfPresent(String.self, forKey: .currency)
        self.timezone = try container.decodeIfPresent(String.self, forKey: .timezone)
        self.language = try container.decodeIfPresent(String.self, forKey: .language)
        self.message = try container.decodeIfPresent(String.self, forKey: .message)
        self.logoUrl = try container.decodeIfPresent(String.self, forKey: .logoUrl)
        self.proFormaInvoiceCreationDate = try container.decodeIfPresent(Int64.self, forKey: .proFormaInvoiceCreationDate)
        self.proFormaInvoiceCreationDateDisplay = try container.decodeIfPresent(String.self, forKey: .proFormaInvoiceCreationDateDisplay)
        self.proFormaInvoiceCreationDateDisplayIso8601 = try container.decodeIfPresent(String.self, forKey: .proFormaInvoiceCreationDateDisplayIso8601)
        self.proFormaInvoiceExpirationDate = try container.decodeIfPresent(Int64.self, forKey: .proFormaInvoiceExpirationDate)
        self.proFormaInvoiceExpirationDateDisplay = try container.decodeIfPresent(String.self, forKey: .proFormaInvoiceExpirationDateDisplay)
        self.proFormaInvoiceExpirationDateDisplayIso8601 = try container.decodeIfPresent(String.self, forKey: .proFormaInvoiceExpirationDateDisplayIso8601)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.currency, forKey: .currency)
        try container.encodeIfPresent(self.timezone, forKey: .timezone)
        try container.encodeIfPresent(self.language, forKey: .language)
        try container.encodeIfPresent(self.message, forKey: .message)
        try container.encodeIfPresent(self.logoUrl, forKey: .logoUrl)
        try container.encodeIfPresent(self.proFormaInvoiceCreationDate, forKey: .proFormaInvoiceCreationDate)
        try container.encodeIfPresent(self.proFormaInvoiceCreationDateDisplay, forKey: .proFormaInvoiceCreationDateDisplay)
        try container.encodeIfPresent(self.proFormaInvoiceCreationDateDisplayIso8601, forKey: .proFormaInvoiceCreationDateDisplayIso8601)
        try container.encodeIfPresent(self.proFormaInvoiceExpirationDate, forKey: .proFormaInvoiceExpirationDate)
        try container.encodeIfPresent(self.proFormaInvoiceExpirationDateDisplay, forKey: .proFormaInvoiceExpirationDateDisplay)
        try container.encodeIfPresent(self.proFormaInvoiceExpirationDateDisplayIso8601, forKey: .proFormaInvoiceExpirationDateDisplayIso8601)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case currency
        case timezone
        case language
        case message
        case logoUrl
        case proFormaInvoiceCreationDate
        case proFormaInvoiceCreationDateDisplay
        case proFormaInvoiceCreationDateDisplayIso8601 = "proFormaInvoiceCreationDateDisplayISO8601"
        case proFormaInvoiceExpirationDate
        case proFormaInvoiceExpirationDateDisplay
        case proFormaInvoiceExpirationDateDisplayIso8601 = "proFormaInvoiceExpirationDateDisplayISO8601"
    }
}