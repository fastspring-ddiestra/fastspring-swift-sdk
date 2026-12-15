import Foundation

public struct ConvertExpiredTrialWithoutPaymentMethodResponseItemsItem: Codable, Hashable, Sendable {
    /// Unique identifier to reference a specific product, also known as the product path ID.
    public let product: String?
    /// Quantity of the product.
    public let quantity: Int?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        product: String? = nil,
        quantity: Int? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.product = product
        self.quantity = quantity
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.quantity = try container.decodeIfPresent(Int.self, forKey: .quantity)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeIfPresent(self.quantity, forKey: .quantity)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case product
        case quantity
    }
}