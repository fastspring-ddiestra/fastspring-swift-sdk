import Foundation

public struct PostReturnsRequestReturnsItemItemsItem: Codable, Hashable, Sendable {
    /// Unique product path ID of the item.
    public let product: String
    /// Amount for partial refunds. Decimal values are accepted for most currencies.
    public let amount: Double?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        product: String,
        amount: Double? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.product = product
        self.amount = amount
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.product = try container.decode(String.self, forKey: .product)
        self.amount = try container.decodeIfPresent(Double.self, forKey: .amount)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.product, forKey: .product)
        try container.encodeIfPresent(self.amount, forKey: .amount)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case product
        case amount
    }
}