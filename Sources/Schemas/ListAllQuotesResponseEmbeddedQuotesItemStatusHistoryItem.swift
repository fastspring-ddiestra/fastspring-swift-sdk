import Foundation

public struct ListAllQuotesResponseEmbeddedQuotesItemStatusHistoryItem: Codable, Hashable, Sendable {
    /// The status to which the quote was updated.
    public let statusUpdatedTo: String?
    /// Full name of the person (or system) updating the status.
    public let statusUpdatedByFullName: String?
    /// Email of the user (or system) who updated the status.
    public let statusUpdatedByEmail: String?
    /// Timestamp of the status update.
    public let statusUpdatedOn: Date?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        statusUpdatedTo: String? = nil,
        statusUpdatedByFullName: String? = nil,
        statusUpdatedByEmail: String? = nil,
        statusUpdatedOn: Date? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.statusUpdatedTo = statusUpdatedTo
        self.statusUpdatedByFullName = statusUpdatedByFullName
        self.statusUpdatedByEmail = statusUpdatedByEmail
        self.statusUpdatedOn = statusUpdatedOn
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.statusUpdatedTo = try container.decodeIfPresent(String.self, forKey: .statusUpdatedTo)
        self.statusUpdatedByFullName = try container.decodeIfPresent(String.self, forKey: .statusUpdatedByFullName)
        self.statusUpdatedByEmail = try container.decodeIfPresent(String.self, forKey: .statusUpdatedByEmail)
        self.statusUpdatedOn = try container.decodeIfPresent(Date.self, forKey: .statusUpdatedOn)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.statusUpdatedTo, forKey: .statusUpdatedTo)
        try container.encodeIfPresent(self.statusUpdatedByFullName, forKey: .statusUpdatedByFullName)
        try container.encodeIfPresent(self.statusUpdatedByEmail, forKey: .statusUpdatedByEmail)
        try container.encodeIfPresent(self.statusUpdatedOn, forKey: .statusUpdatedOn)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case statusUpdatedTo
        case statusUpdatedByFullName
        case statusUpdatedByEmail
        case statusUpdatedOn
    }
}