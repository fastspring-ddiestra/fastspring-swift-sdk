import Foundation

/// Error body returned by the account, order, product and subscription resources.
public struct ResourceErrorResponse: Codable, Hashable, Sendable {
    public let id: String?
    public let account: String?
    public let action: String
    public let result: ResourceErrorResponseResult
    /// Map of field name to error message.
    public let error: [String: String]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        account: String? = nil,
        action: String,
        result: ResourceErrorResponseResult,
        error: [String: String],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.account = account
        self.action = action
        self.result = result
        self.error = error
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.account = try container.decodeIfPresent(String.self, forKey: .account)
        self.action = try container.decode(String.self, forKey: .action)
        self.result = try container.decode(ResourceErrorResponseResult.self, forKey: .result)
        self.error = try container.decode([String: String].self, forKey: .error)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.account, forKey: .account)
        try container.encode(self.action, forKey: .action)
        try container.encode(self.result, forKey: .result)
        try container.encode(self.error, forKey: .error)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case account
        case action
        case result
        case error
    }
}