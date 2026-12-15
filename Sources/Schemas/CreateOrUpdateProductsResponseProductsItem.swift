import Foundation

public struct CreateOrUpdateProductsResponseProductsItem: Codable, Hashable, Sendable {
    /// The product identifier.
    public let product: String?
    /// The action performed on the product, `product.create` or `product.update`.
    public let action: String?
    /// The unique identifier of the product. Present when `action` is `product.create`.
    public let createdId: String?
    /// The unique identifier of the product. Present when `action` is `product.update`.
    public let updatedId: String?
    /// The result of the action (e.g., success or error).
    public let result: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        product: String? = nil,
        action: String? = nil,
        createdId: String? = nil,
        updatedId: String? = nil,
        result: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.product = product
        self.action = action
        self.createdId = createdId
        self.updatedId = updatedId
        self.result = result
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.createdId = try container.decodeIfPresent(String.self, forKey: .createdId)
        self.updatedId = try container.decodeIfPresent(String.self, forKey: .updatedId)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.createdId, forKey: .createdId)
        try container.encodeIfPresent(self.updatedId, forKey: .updatedId)
        try container.encodeIfPresent(self.result, forKey: .result)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case product
        case action
        case createdId = "created.id"
        case updatedId = "updated.id"
        case result
    }
}