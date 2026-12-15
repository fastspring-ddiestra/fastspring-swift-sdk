import Foundation

public struct SubscriptionEntriesErrorResponse: Codable, Hashable, Sendable {
    /// Descriptive error message explaining the issue.
    public let message: String?
    /// List of parameters related to the error. Typically empty in this scenario.
    public let params: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        message: String? = nil,
        params: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.message = message
        self.params = params
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.message = try container.decodeIfPresent(String.self, forKey: .message)
        self.params = try container.decodeIfPresent([String].self, forKey: .params)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.message, forKey: .message)
        try container.encodeIfPresent(self.params, forKey: .params)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case message
        case params
    }
}