import Foundation

/// Container for the group details.
public struct CreateCoTermGroupRequestCoTermGroup: Codable, Hashable, Sendable {
    /// A human-readable name for the group.
    public let displayName: String?
    /// List of Subscription IDs to include in the group.
    public let subscriptions: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        displayName: String? = nil,
        subscriptions: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.displayName = displayName
        self.subscriptions = subscriptions
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
        self.subscriptions = try container.decodeIfPresent([String].self, forKey: .subscriptions)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.displayName, forKey: .displayName)
        try container.encodeIfPresent(self.subscriptions, forKey: .subscriptions)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case displayName
        case subscriptions
    }
}