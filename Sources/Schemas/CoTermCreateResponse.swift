import Foundation

/// Response returned upon successful creation of a group.
public struct CoTermCreateResponse: Codable, Hashable, Sendable {
    /// The action performed.
    public let action: String?
    /// The result of the operation.
    public let result: String?
    /// Account ID associated with the group.
    public let accountId: String?
    public let coTermGroup: CoTermGroupObject?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String? = nil,
        result: String? = nil,
        accountId: String? = nil,
        coTermGroup: CoTermGroupObject? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.result = result
        self.accountId = accountId
        self.coTermGroup = coTermGroup
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.accountId = try container.decodeIfPresent(String.self, forKey: .accountId)
        self.coTermGroup = try container.decodeIfPresent(CoTermGroupObject.self, forKey: .coTermGroup)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.accountId, forKey: .accountId)
        try container.encodeIfPresent(self.coTermGroup, forKey: .coTermGroup)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case result
        case accountId
        case coTermGroup
    }
}