import Foundation

public struct GetASubscriptionResponseAddonsItem: Codable, Hashable, Sendable {
    /// Product path of the add-on.
    public let product: String?
    /// SKU of the add-on.
    public let sku: String?
    /// Display name of the add-on.
    public let display: String?
    /// Quantity of the add-on product.
    public let quantity: Int?
    /// Price of the add-on product.
    public let price: Double?
    /// Human-readable display of the add-on price.
    public let priceDisplay: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        product: String? = nil,
        sku: String? = nil,
        display: String? = nil,
        quantity: Int? = nil,
        price: Double? = nil,
        priceDisplay: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.product = product
        self.sku = sku
        self.display = display
        self.quantity = quantity
        self.price = price
        self.priceDisplay = priceDisplay
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.sku = try container.decodeIfPresent(String.self, forKey: .sku)
        self.display = try container.decodeIfPresent(String.self, forKey: .display)
        self.quantity = try container.decodeIfPresent(Int.self, forKey: .quantity)
        self.price = try container.decodeIfPresent(Double.self, forKey: .price)
        self.priceDisplay = try container.decodeIfPresent(String.self, forKey: .priceDisplay)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeIfPresent(self.sku, forKey: .sku)
        try container.encodeIfPresent(self.display, forKey: .display)
        try container.encodeIfPresent(self.quantity, forKey: .quantity)
        try container.encodeIfPresent(self.price, forKey: .price)
        try container.encodeIfPresent(self.priceDisplay, forKey: .priceDisplay)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case product
        case sku
        case display
        case quantity
        case price
        case priceDisplay
    }
}