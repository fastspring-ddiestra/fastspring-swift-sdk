import Foundation

public struct UpdateOrderTagsRequestOrdersItem: Codable, Hashable, Sendable {
    /// The order ID to be updated.
    public let order: String
    public let tags: UpdateOrderTagsRequestOrdersItemTags?
    public let items: [UpdateOrderTagsRequestOrdersItemItemsItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        order: String,
        tags: UpdateOrderTagsRequestOrdersItemTags? = nil,
        items: [UpdateOrderTagsRequestOrdersItemItemsItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.order = order
        self.tags = tags
        self.items = items
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.order = try container.decode(String.self, forKey: .order)
        self.tags = try container.decodeIfPresent(UpdateOrderTagsRequestOrdersItemTags.self, forKey: .tags)
        self.items = try container.decodeIfPresent([UpdateOrderTagsRequestOrdersItemItemsItem].self, forKey: .items)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.order, forKey: .order)
        try container.encodeIfPresent(self.tags, forKey: .tags)
        try container.encodeIfPresent(self.items, forKey: .items)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case order
        case tags
        case items
    }
}