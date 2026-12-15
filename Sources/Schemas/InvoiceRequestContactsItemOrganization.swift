import Foundation

/// Organization associated with the contact.
public struct InvoiceRequestContactsItemOrganization: Codable, Hashable, Sendable {
    /// Legal name of the organization.
    public let organizationName: String?
    /// Type or classification of the organization.
    public let organizationType: String?
    /// Internal or external reference ID for the organization.
    public let organizationReference: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        organizationName: String? = nil,
        organizationType: String? = nil,
        organizationReference: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.organizationName = organizationName
        self.organizationType = organizationType
        self.organizationReference = organizationReference
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.organizationName = try container.decodeIfPresent(String.self, forKey: .organizationName)
        self.organizationType = try container.decodeIfPresent(String.self, forKey: .organizationType)
        self.organizationReference = try container.decodeIfPresent(String.self, forKey: .organizationReference)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.organizationName, forKey: .organizationName)
        try container.encodeIfPresent(self.organizationType, forKey: .organizationType)
        try container.encodeIfPresent(self.organizationReference, forKey: .organizationReference)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case organizationName
        case organizationType
        case organizationReference
    }
}