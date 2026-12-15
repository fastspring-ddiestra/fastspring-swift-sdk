import Foundation

public struct GetDownloadIdResponseBadErrorsItem: Codable, Hashable, Sendable {
    /// A code representing the specific error condition.
    public let errorCode: String?
    /// The name of the field or property involved in the error, if applicable.
    public let field: String?
    /// A description of this specific error.
    public let message: String?
    /// The value that was rejected or caused the error, if asynchronously.
    public let rejectedValue: Nullable<String>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        errorCode: String? = nil,
        field: String? = nil,
        message: String? = nil,
        rejectedValue: Nullable<String>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.errorCode = errorCode
        self.field = field
        self.message = message
        self.rejectedValue = rejectedValue
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.errorCode = try container.decodeIfPresent(String.self, forKey: .errorCode)
        self.field = try container.decodeIfPresent(String.self, forKey: .field)
        self.message = try container.decodeIfPresent(String.self, forKey: .message)
        self.rejectedValue = try container.decodeNullableIfPresent(String.self, forKey: .rejectedValue)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.errorCode, forKey: .errorCode)
        try container.encodeIfPresent(self.field, forKey: .field)
        try container.encodeIfPresent(self.message, forKey: .message)
        try container.encodeNullableIfPresent(self.rejectedValue, forKey: .rejectedValue)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case errorCode
        case field
        case message
        case rejectedValue
    }
}