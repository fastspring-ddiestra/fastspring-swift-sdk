import Foundation

/// Error response schema when resuming a subscription fails.
public struct ResumeSubscriptionErrorResponse: Codable, Hashable, Sendable {
    /// The action that was attempted.
    public let action: String?
    /// The result of the action, indicating an error.
    public let result: String?
    /// Details about the error that occurred.
    public let error: ResumeSubscriptionErrorResponseError?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String? = nil,
        result: String? = nil,
        error: ResumeSubscriptionErrorResponseError? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.result = result
        self.error = error
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.error = try container.decodeIfPresent(ResumeSubscriptionErrorResponseError.self, forKey: .error)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.error, forKey: .error)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case result
        case error
    }
}