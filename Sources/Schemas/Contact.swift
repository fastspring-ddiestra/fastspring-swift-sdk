import Foundation

/// Contact details used in invoice communication and processing.
public struct Contact: Codable, Hashable, Sendable {
    /// Unique ID for the contact.
    public let id: String?
    /// Email address of the contact.
    public let email: String?
    /// First name of the contact.
    public let firstName: String?
    /// Last name of the contact.
    public let lastName: String?
    /// Full name of the contact (if applicable).
    public let fullName: String?
    /// Company name this contact represents.
    public let companyName: String?
    /// Contact's phone number.
    public let phoneNumber: String?
    /// Website URL for the contact or company.
    public let website: String?
    /// Role of the contact in the invoice (e.g., SHIP-TO, BILL-TO, PAYMENT_FACILITATOR).
    public let contactType: String?
    /// Optional reference to an external service’s contact ID.
    public let contactServiceId: String?
    /// Optional reference to an external service’s organization ID.
    public let contactOrganizationId: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        email: String? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        fullName: String? = nil,
        companyName: String? = nil,
        phoneNumber: String? = nil,
        website: String? = nil,
        contactType: String? = nil,
        contactServiceId: String? = nil,
        contactOrganizationId: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.email = email
        self.firstName = firstName
        self.lastName = lastName
        self.fullName = fullName
        self.companyName = companyName
        self.phoneNumber = phoneNumber
        self.website = website
        self.contactType = contactType
        self.contactServiceId = contactServiceId
        self.contactOrganizationId = contactOrganizationId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.email = try container.decodeIfPresent(String.self, forKey: .email)
        self.firstName = try container.decodeIfPresent(String.self, forKey: .firstName)
        self.lastName = try container.decodeIfPresent(String.self, forKey: .lastName)
        self.fullName = try container.decodeIfPresent(String.self, forKey: .fullName)
        self.companyName = try container.decodeIfPresent(String.self, forKey: .companyName)
        self.phoneNumber = try container.decodeIfPresent(String.self, forKey: .phoneNumber)
        self.website = try container.decodeIfPresent(String.self, forKey: .website)
        self.contactType = try container.decodeIfPresent(String.self, forKey: .contactType)
        self.contactServiceId = try container.decodeIfPresent(String.self, forKey: .contactServiceId)
        self.contactOrganizationId = try container.decodeIfPresent(String.self, forKey: .contactOrganizationId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.email, forKey: .email)
        try container.encodeIfPresent(self.firstName, forKey: .firstName)
        try container.encodeIfPresent(self.lastName, forKey: .lastName)
        try container.encodeIfPresent(self.fullName, forKey: .fullName)
        try container.encodeIfPresent(self.companyName, forKey: .companyName)
        try container.encodeIfPresent(self.phoneNumber, forKey: .phoneNumber)
        try container.encodeIfPresent(self.website, forKey: .website)
        try container.encodeIfPresent(self.contactType, forKey: .contactType)
        try container.encodeIfPresent(self.contactServiceId, forKey: .contactServiceId)
        try container.encodeIfPresent(self.contactOrganizationId, forKey: .contactOrganizationId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case email
        case firstName
        case lastName
        case fullName
        case companyName
        case phoneNumber
        case website
        case contactType
        case contactServiceId
        case contactOrganizationId
    }
}