import Foundation

/// Standard error response for a 404 Not Found status.
public struct ErrorNotFoundResponse: Codable, Hashable, Sendable {
    /// Status identifier for the error.
    public let status: String?
    /// Time when the error occurred (ISO 8601 format).
    public let timestamp: Date?
    /// Unique trace ID for debugging and request tracking.
    public let id: String?
    /// Summary of the error.
    public let message: String?
    /// Additional details about the error.
    public let details: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        status: String? = nil,
        timestamp: Date? = nil,
        id: String? = nil,
        message: String? = nil,
        details: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.status = status
        self.timestamp = timestamp
        self.id = id
        self.message = message
        self.details = details
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.status = try container.decodeIfPresent(String.self, forKey: .status)
        self.timestamp = try container.decodeIfPresent(Date.self, forKey: .timestamp)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.message = try container.decodeIfPresent(String.self, forKey: .message)
        self.details = try container.decodeIfPresent(String.self, forKey: .details)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.status, forKey: .status)
        try container.encodeIfPresent(self.timestamp, forKey: .timestamp)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.message, forKey: .message)
        try container.encodeIfPresent(self.details, forKey: .details)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case status
        case timestamp
        case id
        case message
        case details
    }
}