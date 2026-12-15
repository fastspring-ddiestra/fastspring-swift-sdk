import Foundation

public struct UpdateOrderTagsRequestOrdersItemItemsItem: Codable, Hashable, Sendable {
    /// The product path of the product whose attributes will be added or updated.
    public let product: String?
    public let attributes: UpdateOrderTagsRequestOrdersItemItemsItemAttributes?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        product: String? = nil,
        attributes: UpdateOrderTagsRequestOrdersItemItemsItemAttributes? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.product = product
        self.attributes = attributes
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.attributes = try container.decodeIfPresent(UpdateOrderTagsRequestOrdersItemItemsItemAttributes.self, forKey: .attributes)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeIfPresent(self.attributes, forKey: .attributes)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case product
        case attributes
    }
}