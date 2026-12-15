import Foundation

/// Response returned after deleting a co-term group.
public struct CoTermDeleteResponse: Codable, Hashable, Sendable {
    /// The action performed.
    public let action: String?
    /// The result of the operation.
    public let result: String?
    /// List of subscriptions that were ungrouped.
    public let subscriptions: [CoTermDeleteResponseSubscriptionsItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String? = nil,
        result: String? = nil,
        subscriptions: [CoTermDeleteResponseSubscriptionsItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.result = result
        self.subscriptions = subscriptions
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.subscriptions = try container.decodeIfPresent([CoTermDeleteResponseSubscriptionsItem].self, forKey: .subscriptions)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.subscriptions, forKey: .subscriptions)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case result
        case subscriptions
    }
}