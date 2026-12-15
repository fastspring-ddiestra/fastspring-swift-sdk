import Foundation

/// Additional custom attributes for the product, represented as key-value pairs.
public struct CreateoneormorenewproductsRequestProductsItemAttributes: Codable, Hashable, Sendable {
    /// The color of the product.
    public let color: String?
    /// The storage capacity of the product (e.g., "256GB", "1TB").
    public let storage: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        color: String? = nil,
        storage: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.color = color
        self.storage = storage
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.color = try container.decodeIfPresent(String.self, forKey: .color)
        self.storage = try container.decodeIfPresent(String.self, forKey: .storage)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.color, forKey: .color)
        try container.encodeIfPresent(self.storage, forKey: .storage)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case color
        case storage
    }
}