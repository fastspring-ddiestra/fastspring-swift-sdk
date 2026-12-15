import Foundation

/// Result of creating or updating the offers of one product.
public struct ProductOffersResponses: Codable, Hashable, Sendable {
    /// The product path ID.
    public let product: String?
    /// The action performed.
    public let action: String?
    /// The result of the request.
    public let result: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        product: String? = nil,
        action: String? = nil,
        result: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.product = product
        self.action = action
        self.result = result
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case product
        case action
        case result
    }
}