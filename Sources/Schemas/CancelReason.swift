import Foundation

/// Metadata for cancel reasons displayed in the survey.
public struct CancelReason: Codable, Hashable, Sendable {
    /// Unique ID for the cancel reason.
    public let id: CancelReasonId?
    /// Predefined name for the cancel reason.
    public let name: CancelReasonName?
    /// Label shown to users in the cancel survey UI.
    public let displayName: String?
    /// Whether the reason is currently shown in the survey.
    public let enabled: Bool?
    /// Long-form explanation of the reason shown in the UI.
    public let description: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: CancelReasonId? = nil,
        name: CancelReasonName? = nil,
        displayName: String? = nil,
        enabled: Bool? = nil,
        description: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.name = name
        self.displayName = displayName
        self.enabled = enabled
        self.description = description
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(CancelReasonId.self, forKey: .id)
        self.name = try container.decodeIfPresent(CancelReasonName.self, forKey: .name)
        self.displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
        self.enabled = try container.decodeIfPresent(Bool.self, forKey: .enabled)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encodeIfPresent(self.displayName, forKey: .displayName)
        try container.encodeIfPresent(self.enabled, forKey: .enabled)
        try container.encodeIfPresent(self.description, forKey: .description)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case name
        case displayName
        case enabled
        case description
    }
}