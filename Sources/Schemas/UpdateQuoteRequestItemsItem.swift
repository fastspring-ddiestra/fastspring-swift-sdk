import Foundation

/// Item definition for the quote.
public struct UpdateQuoteRequestItemsItem: Codable, Hashable, Sendable {
    /// Product identifier or name.
    public let product: String
    /// Quantity of the product.
    public let quantity: Int?
    /// List price per unit in base currency.
    public let unitListPrice: Double?
    /// Custom key-value pairs to attach to this quote item. Use to carry per-item metadata (such as license type, seat count, or customer reference) into downstream fulfillment and order workflows.
    /// Send as a JSON object with string values. Arrays, numbers, and booleans are rejected. A JSON-encoded string is accepted for backward compatibility, but new integrations should send an object.
    public let attributes: Nullable<[String: Nullable<String>]>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        product: String,
        quantity: Int? = nil,
        unitListPrice: Double? = nil,
        attributes: Nullable<[String: Nullable<String>]>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.product = product
        self.quantity = quantity
        self.unitListPrice = unitListPrice
        self.attributes = attributes
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.product = try container.decode(String.self, forKey: .product)
        self.quantity = try container.decodeIfPresent(Int.self, forKey: .quantity)
        self.unitListPrice = try container.decodeIfPresent(Double.self, forKey: .unitListPrice)
        self.attributes = try container.decodeNullableIfPresent([String: Nullable<String>].self, forKey: .attributes)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.product, forKey: .product)
        try container.encodeIfPresent(self.quantity, forKey: .quantity)
        try container.encodeIfPresent(self.unitListPrice, forKey: .unitListPrice)
        try container.encodeNullableIfPresent(self.attributes, forKey: .attributes)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case product
        case quantity
        case unitListPrice
        case attributes
    }
}