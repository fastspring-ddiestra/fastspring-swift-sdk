import Foundation

public struct GetReturnsResponseReturnsItemItemsItem: Codable, Hashable, Sendable {
    /// Product identifier.
    public let product: String?
    /// Quantity of the product returned.
    public let quantity: Double?
    /// Display name of the product.
    public let display: String?
    /// SKU of the product.
    public let sku: Nullable<String>?
    /// Type of refund (e.g., Partial Refund).
    public let refundType: String?
    /// Subtotal amount for the item.
    public let subtotal: Double?
    /// Formatted display of the subtotal amount.
    public let subtotalDisplay: String?
    /// Subtotal amount in payout currency.
    public let subtotalInPayoutCurrency: Double?
    /// Formatted display of the subtotal amount in payout currency.
    public let subtotalInPayoutCurrencyDisplay: String?
    /// Attributes associated with the item.
    public let attributes: [String: String]?
    /// Withholdings applied to the item.
    public let withholdings: GetReturnsResponseReturnsItemItemsItemWithholdings?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        product: String? = nil,
        quantity: Double? = nil,
        display: String? = nil,
        sku: Nullable<String>? = nil,
        refundType: String? = nil,
        subtotal: Double? = nil,
        subtotalDisplay: String? = nil,
        subtotalInPayoutCurrency: Double? = nil,
        subtotalInPayoutCurrencyDisplay: String? = nil,
        attributes: [String: String]? = nil,
        withholdings: GetReturnsResponseReturnsItemItemsItemWithholdings? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.product = product
        self.quantity = quantity
        self.display = display
        self.sku = sku
        self.refundType = refundType
        self.subtotal = subtotal
        self.subtotalDisplay = subtotalDisplay
        self.subtotalInPayoutCurrency = subtotalInPayoutCurrency
        self.subtotalInPayoutCurrencyDisplay = subtotalInPayoutCurrencyDisplay
        self.attributes = attributes
        self.withholdings = withholdings
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.quantity = try container.decodeIfPresent(Double.self, forKey: .quantity)
        self.display = try container.decodeIfPresent(String.self, forKey: .display)
        self.sku = try container.decodeNullableIfPresent(String.self, forKey: .sku)
        self.refundType = try container.decodeIfPresent(String.self, forKey: .refundType)
        self.subtotal = try container.decodeIfPresent(Double.self, forKey: .subtotal)
        self.subtotalDisplay = try container.decodeIfPresent(String.self, forKey: .subtotalDisplay)
        self.subtotalInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .subtotalInPayoutCurrency)
        self.subtotalInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .subtotalInPayoutCurrencyDisplay)
        self.attributes = try container.decodeIfPresent([String: String].self, forKey: .attributes)
        self.withholdings = try container.decodeIfPresent(GetReturnsResponseReturnsItemItemsItemWithholdings.self, forKey: .withholdings)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeIfPresent(self.quantity, forKey: .quantity)
        try container.encodeIfPresent(self.display, forKey: .display)
        try container.encodeNullableIfPresent(self.sku, forKey: .sku)
        try container.encodeIfPresent(self.refundType, forKey: .refundType)
        try container.encodeIfPresent(self.subtotal, forKey: .subtotal)
        try container.encodeIfPresent(self.subtotalDisplay, forKey: .subtotalDisplay)
        try container.encodeIfPresent(self.subtotalInPayoutCurrency, forKey: .subtotalInPayoutCurrency)
        try container.encodeIfPresent(self.subtotalInPayoutCurrencyDisplay, forKey: .subtotalInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.attributes, forKey: .attributes)
        try container.encodeIfPresent(self.withholdings, forKey: .withholdings)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case product
        case quantity
        case display
        case sku
        case refundType
        case subtotal
        case subtotalDisplay
        case subtotalInPayoutCurrency
        case subtotalInPayoutCurrencyDisplay
        case attributes
        case withholdings
    }
}