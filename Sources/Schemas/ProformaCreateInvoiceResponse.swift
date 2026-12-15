import Foundation

public struct ProformaCreateInvoiceResponse: Codable, Hashable, Sendable {
    /// Details of the generated proforma invoice.
    public let invoice: ProformaCreateInvoiceResponseInvoice?
    /// Header details of the proforma invoice.
    public let proformaInvoiceHeader: ProformaCreateInvoiceResponseProformaInvoiceHeader?
    /// Support contact details.
    public let supportContact: ProformaCreateInvoiceResponseSupportContact?
    /// Merchant contact details.
    public let merchantContact: ProformaCreateInvoiceResponseMerchantContact?
    /// Co-term data if applicable.
    public let coTerm: ProformaCreateInvoiceResponseCoTerm?
    /// Customer contact details.
    public let contact: ProformaCreateInvoiceResponseContact?
    /// Details of the items in the proforma invoice.
    public let items: ProformaCreateInvoiceResponseItems?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        invoice: ProformaCreateInvoiceResponseInvoice? = nil,
        proformaInvoiceHeader: ProformaCreateInvoiceResponseProformaInvoiceHeader? = nil,
        supportContact: ProformaCreateInvoiceResponseSupportContact? = nil,
        merchantContact: ProformaCreateInvoiceResponseMerchantContact? = nil,
        coTerm: ProformaCreateInvoiceResponseCoTerm? = nil,
        contact: ProformaCreateInvoiceResponseContact? = nil,
        items: ProformaCreateInvoiceResponseItems? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.invoice = invoice
        self.proformaInvoiceHeader = proformaInvoiceHeader
        self.supportContact = supportContact
        self.merchantContact = merchantContact
        self.coTerm = coTerm
        self.contact = contact
        self.items = items
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.invoice = try container.decodeIfPresent(ProformaCreateInvoiceResponseInvoice.self, forKey: .invoice)
        self.proformaInvoiceHeader = try container.decodeIfPresent(ProformaCreateInvoiceResponseProformaInvoiceHeader.self, forKey: .proformaInvoiceHeader)
        self.supportContact = try container.decodeIfPresent(ProformaCreateInvoiceResponseSupportContact.self, forKey: .supportContact)
        self.merchantContact = try container.decodeIfPresent(ProformaCreateInvoiceResponseMerchantContact.self, forKey: .merchantContact)
        self.coTerm = try container.decodeIfPresent(ProformaCreateInvoiceResponseCoTerm.self, forKey: .coTerm)
        self.contact = try container.decodeIfPresent(ProformaCreateInvoiceResponseContact.self, forKey: .contact)
        self.items = try container.decodeIfPresent(ProformaCreateInvoiceResponseItems.self, forKey: .items)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.invoice, forKey: .invoice)
        try container.encodeIfPresent(self.proformaInvoiceHeader, forKey: .proformaInvoiceHeader)
        try container.encodeIfPresent(self.supportContact, forKey: .supportContact)
        try container.encodeIfPresent(self.merchantContact, forKey: .merchantContact)
        try container.encodeIfPresent(self.coTerm, forKey: .coTerm)
        try container.encodeIfPresent(self.contact, forKey: .contact)
        try container.encodeIfPresent(self.items, forKey: .items)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case invoice
        case proformaInvoiceHeader
        case supportContact
        case merchantContact
        case coTerm
        case contact
        case items
    }
}