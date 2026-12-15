import Foundation

public struct CancelSurveyResponseSubscriptionProduct: Codable, Hashable, Sendable {
    /// Unique identifier to reference a specific product, also known as the product path ID.
    public let path: String?
    /// Display name of the product.
    public let displayName: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        path: String? = nil,
        displayName: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.path = path
        self.displayName = displayName
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.path = try container.decodeIfPresent(String.self, forKey: .path)
        self.displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.path, forKey: .path)
        try container.encodeIfPresent(self.displayName, forKey: .displayName)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case path
        case displayName
    }
}