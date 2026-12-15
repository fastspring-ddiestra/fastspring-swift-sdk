import Foundation

public struct UpdateOrderTagsError400NotValidOrdersItemError: Codable, Hashable, Sendable {
    /// A message describing the error.
    public let itemsProductPath: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        itemsProductPath: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.itemsProductPath = itemsProductPath
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.itemsProductPath = try container.decodeIfPresent(String.self, forKey: .itemsProductPath)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.itemsProductPath, forKey: .itemsProductPath)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case itemsProductPath = "items.product-path"
    }
}