import Foundation

/// Response returned after updating a group (Add/Remove).
public struct CoTermUpdateResponse: Codable, Hashable, Sendable {
    /// The action performed.
    public let action: String?
    /// The result of the operation.
    public let result: String?
    /// Results of the add/remove operation. Contains status or full preview details.
    public let coTermChangesResult: [SubscriptionChangeResult]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String? = nil,
        result: String? = nil,
        coTermChangesResult: [SubscriptionChangeResult]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.result = result
        self.coTermChangesResult = coTermChangesResult
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.coTermChangesResult = try container.decodeIfPresent([SubscriptionChangeResult].self, forKey: .coTermChangesResult)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.coTermChangesResult, forKey: .coTermChangesResult)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case result
        case coTermChangesResult
    }
}