import Foundation

/// Nested object representing the group data in a Create response.
public struct CoTermGroupObject: Codable, Hashable, Sendable {
    /// Unique identifier for the co-term group.
    public let coTermGroupId: String?
    /// Display name of the group.
    public let displayName: String?
    /// List of criteria used to validate the group.
    public let groupingCriteria: [GroupingCriteria]?
    /// List of subscriptions in the group.
    public let subscriptions: [CoTermGroupObjectSubscriptionsItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        coTermGroupId: String? = nil,
        displayName: String? = nil,
        groupingCriteria: [GroupingCriteria]? = nil,
        subscriptions: [CoTermGroupObjectSubscriptionsItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.coTermGroupId = coTermGroupId
        self.displayName = displayName
        self.groupingCriteria = groupingCriteria
        self.subscriptions = subscriptions
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.coTermGroupId = try container.decodeIfPresent(String.self, forKey: .coTermGroupId)
        self.displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
        self.groupingCriteria = try container.decodeIfPresent([GroupingCriteria].self, forKey: .groupingCriteria)
        self.subscriptions = try container.decodeIfPresent([CoTermGroupObjectSubscriptionsItem].self, forKey: .subscriptions)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.coTermGroupId, forKey: .coTermGroupId)
        try container.encodeIfPresent(self.displayName, forKey: .displayName)
        try container.encodeIfPresent(self.groupingCriteria, forKey: .groupingCriteria)
        try container.encodeIfPresent(self.subscriptions, forKey: .subscriptions)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case coTermGroupId
        case displayName
        case groupingCriteria
        case subscriptions
    }
}