import Foundation

/// Schema for an error response indicating a bad request or other invalid state.
public struct PostSubscriptionResponseBad: Codable, Hashable, Sendable {
    /// HTTP status code.
    public let status: String?
    /// Timestamp indicating when the error occurred.
    public let timestamp: String?
    /// A unique identifier for this particular error instance.
    public let id: String?
    /// An error message describing the issue.
    public let message: String?
    /// Additional details or context about the error, if available.
    public let details: Nullable<String>?
    public let errors: [PostSubscriptionResponseBadErrorsItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        status: String? = nil,
        timestamp: String? = nil,
        id: String? = nil,
        message: String? = nil,
        details: Nullable<String>? = nil,
        errors: [PostSubscriptionResponseBadErrorsItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.status = status
        self.timestamp = timestamp
        self.id = id
        self.message = message
        self.details = details
        self.errors = errors
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.status = try container.decodeIfPresent(String.self, forKey: .status)
        self.timestamp = try container.decodeIfPresent(String.self, forKey: .timestamp)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.message = try container.decodeIfPresent(String.self, forKey: .message)
        self.details = try container.decodeNullableIfPresent(String.self, forKey: .details)
        self.errors = try container.decodeIfPresent([PostSubscriptionResponseBadErrorsItem].self, forKey: .errors)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.status, forKey: .status)
        try container.encodeIfPresent(self.timestamp, forKey: .timestamp)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.message, forKey: .message)
        try container.encodeNullableIfPresent(self.details, forKey: .details)
        try container.encodeIfPresent(self.errors, forKey: .errors)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case status
        case timestamp
        case id
        case message
        case details
        case errors
    }
}