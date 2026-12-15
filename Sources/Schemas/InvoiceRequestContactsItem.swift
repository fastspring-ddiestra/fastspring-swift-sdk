import Foundation

public struct InvoiceRequestContactsItem: Codable, Hashable, Sendable {
    /// Role of the contact in the invoice.
    public let contactType: InvoiceRequestContactsItemContactType
    public let contact: InvoiceRequestContact
    public let address: InvoiceRequestContactsItemAddress?
    /// Organization associated with the contact.
    public let organization: InvoiceRequestContactsItemOrganization?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        contactType: InvoiceRequestContactsItemContactType,
        contact: InvoiceRequestContact,
        address: InvoiceRequestContactsItemAddress? = nil,
        organization: InvoiceRequestContactsItemOrganization? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.contactType = contactType
        self.contact = contact
        self.address = address
        self.organization = organization
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.contactType = try container.decode(InvoiceRequestContactsItemContactType.self, forKey: .contactType)
        self.contact = try container.decode(InvoiceRequestContact.self, forKey: .contact)
        self.address = try container.decodeIfPresent(InvoiceRequestContactsItemAddress.self, forKey: .address)
        self.organization = try container.decodeIfPresent(InvoiceRequestContactsItemOrganization.self, forKey: .organization)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.contactType, forKey: .contactType)
        try container.encode(self.contact, forKey: .contact)
        try container.encodeIfPresent(self.address, forKey: .address)
        try container.encodeIfPresent(self.organization, forKey: .organization)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case contactType
        case contact
        case address
        case organization
    }
}