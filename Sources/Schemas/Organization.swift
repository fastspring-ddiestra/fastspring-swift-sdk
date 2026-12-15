import Foundation

/// Organization data associated with a contact.
public struct Organization: Codable, Hashable, Sendable {
    /// Unique ID for the organization.
    public let organizationId: String?
    /// Full legal name of the organization.
    public let organizationName: String?
    /// Type of business entity.
    public let organizationType: String?
    /// Optional reference code for this organization.
    public let organizationReference: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        organizationId: String? = nil,
        organizationName: String? = nil,
        organizationType: String? = nil,
        organizationReference: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.organizationId = organizationId
        self.organizationName = organizationName
        self.organizationType = organizationType
        self.organizationReference = organizationReference
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.organizationId = try container.decodeIfPresent(String.self, forKey: .organizationId)
        self.organizationName = try container.decodeIfPresent(String.self, forKey: .organizationName)
        self.organizationType = try container.decodeIfPresent(String.self, forKey: .organizationType)
        self.organizationReference = try container.decodeIfPresent(String.self, forKey: .organizationReference)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.organizationId, forKey: .organizationId)
        try container.encodeIfPresent(self.organizationName, forKey: .organizationName)
        try container.encodeIfPresent(self.organizationType, forKey: .organizationType)
        try container.encodeIfPresent(self.organizationReference, forKey: .organizationReference)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case organizationId
        case organizationName
        case organizationType
        case organizationReference
    }
}