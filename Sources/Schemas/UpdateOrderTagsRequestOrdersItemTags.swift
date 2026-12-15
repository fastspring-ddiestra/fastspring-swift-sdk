import Foundation

public struct UpdateOrderTagsRequestOrdersItemTags: Codable, Hashable, Sendable {
    /// The order tag to be added or updated.
    public let tagKey1: String?
    /// The order tag to be added or updated.
    public let tagKey2: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        tagKey1: String? = nil,
        tagKey2: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.tagKey1 = tagKey1
        self.tagKey2 = tagKey2
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.tagKey1 = try container.decodeIfPresent(String.self, forKey: .tagKey1)
        self.tagKey2 = try container.decodeIfPresent(String.self, forKey: .tagKey2)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.tagKey1, forKey: .tagKey1)
        try container.encodeIfPresent(self.tagKey2, forKey: .tagKey2)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case tagKey1 = "TagKey1"
        case tagKey2 = "TagKey2"
    }
}