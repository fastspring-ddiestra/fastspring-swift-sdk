import Foundation

public struct ProformaInvoiceResponse: Codable, Hashable, Sendable {
    /// Header details of the proforma invoice.
    public let proformaInvoiceHeader: ProformaInvoiceResponseProformaInvoiceHeader?
    /// Support contact details.
    public let supportContact: ProformaInvoiceResponseSupportContact?
    /// Merchant contact details.
    public let merchantContact: ProformaInvoiceResponseMerchantContact?
    /// Customer contact details.
    public let contact: ProformaInvoiceResponseContact?
    /// Details of the items in the proforma invoice.
    public let items: ProformaInvoiceResponseItems?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        proformaInvoiceHeader: ProformaInvoiceResponseProformaInvoiceHeader? = nil,
        supportContact: ProformaInvoiceResponseSupportContact? = nil,
        merchantContact: ProformaInvoiceResponseMerchantContact? = nil,
        contact: ProformaInvoiceResponseContact? = nil,
        items: ProformaInvoiceResponseItems? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.proformaInvoiceHeader = proformaInvoiceHeader
        self.supportContact = supportContact
        self.merchantContact = merchantContact
        self.contact = contact
        self.items = items
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.proformaInvoiceHeader = try container.decodeIfPresent(ProformaInvoiceResponseProformaInvoiceHeader.self, forKey: .proformaInvoiceHeader)
        self.supportContact = try container.decodeIfPresent(ProformaInvoiceResponseSupportContact.self, forKey: .supportContact)
        self.merchantContact = try container.decodeIfPresent(ProformaInvoiceResponseMerchantContact.self, forKey: .merchantContact)
        self.contact = try container.decodeIfPresent(ProformaInvoiceResponseContact.self, forKey: .contact)
        self.items = try container.decodeIfPresent(ProformaInvoiceResponseItems.self, forKey: .items)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.proformaInvoiceHeader, forKey: .proformaInvoiceHeader)
        try container.encodeIfPresent(self.supportContact, forKey: .supportContact)
        try container.encodeIfPresent(self.merchantContact, forKey: .merchantContact)
        try container.encodeIfPresent(self.contact, forKey: .contact)
        try container.encodeIfPresent(self.items, forKey: .items)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case proformaInvoiceHeader
        case supportContact
        case merchantContact
        case contact
        case items
    }
}