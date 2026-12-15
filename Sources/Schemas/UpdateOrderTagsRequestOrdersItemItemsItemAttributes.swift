import Foundation

public struct UpdateOrderTagsRequestOrdersItemItemsItemAttributes: Codable, Hashable, Sendable {
    /// The attribute to be added or updated.
    public let attributeKey1: String?
    /// The attribute to be added or updated.
    public let attributeKey2: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        attributeKey1: String? = nil,
        attributeKey2: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.attributeKey1 = attributeKey1
        self.attributeKey2 = attributeKey2
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.attributeKey1 = try container.decodeIfPresent(String.self, forKey: .attributeKey1)
        self.attributeKey2 = try container.decodeIfPresent(String.self, forKey: .attributeKey2)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.attributeKey1, forKey: .attributeKey1)
        try container.encodeIfPresent(self.attributeKey2, forKey: .attributeKey2)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case attributeKey1 = "AttributeKey1"
        case attributeKey2 = "AttributeKey2"
    }
}