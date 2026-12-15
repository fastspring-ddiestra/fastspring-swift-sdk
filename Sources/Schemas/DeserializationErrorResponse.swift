import Foundation

/// Returned as a true `400 Bad Request` when the request body contains
/// unknown or unsupported fields.
public struct DeserializationErrorResponse: Codable, Hashable, Sendable {
    /// Error category.
    public let message: String?
    /// Additional error context. Currently always returns an empty array.
    public let params: [JSONValue]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        message: String? = nil,
        params: [JSONValue]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.message = message
        self.params = params
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.message = try container.decodeIfPresent(String.self, forKey: .message)
        self.params = try container.decodeIfPresent([JSONValue].self, forKey: .params)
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