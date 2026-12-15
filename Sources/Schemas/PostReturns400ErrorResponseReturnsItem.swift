import Foundation

public struct PostReturns400ErrorResponseReturnsItem: Codable, Hashable, Sendable {
    /// The action performed on the return.
    public let action: String?
    /// Unique identifier for the return attempt.
    public let `return`: String?
    /// The result of the action (e.g., success or error).
    public let result: String?
    /// Map of error codes (or field names) to human-readable messages.
    public let error: PostReturns400ErrorResponseReturnsItemError?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String? = nil,
        return: String? = nil,
        result: String? = nil,
        error: PostReturns400ErrorResponseReturnsItemError? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.return = `return`
        self.result = result
        self.error = error
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.return = try container.decodeIfPresent(String.self, forKey: .return)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.error = try container.decodeIfPresent(PostReturns400ErrorResponseReturnsItemError.self, forKey: .error)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.return, forKey: .return)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.error, forKey: .error)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case `return`
        case result
        case error
    }
}