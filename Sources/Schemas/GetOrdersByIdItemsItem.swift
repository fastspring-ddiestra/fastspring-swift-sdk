import Foundation

public struct GetOrdersByIdItemsItem: Codable, Hashable, Sendable {
    /// Unique identifier for the product.
    public let product: String?
    /// Quantity of the product ordered.
    public let quantity: Int?
    /// Display name of the product.
    public let display: String?
    /// Stock keeping unit (SKU) identifier if available.
    public let sku: String?
    /// URL link to the product image.
    public let imageUrl: String?
    /// Abbreviated or short display name for the product.
    public let shortDisplay: String?
    /// Subtotal amount for this product in the base currency.
    public let subtotal: Double?
    /// Formatted display for subtotal.
    public let subtotalDisplay: String?
    /// Subtotal amount in payout currency.
    public let subtotalInPayoutCurrency: Double?
    /// Formatted display for subtotal in payout currency.
    public let subtotalInPayoutCurrencyDisplay: String?
    /// Discount amount for the product in base currency.
    public let discount: Double?
    /// Formatted display for the discount amount.
    public let discountDisplay: String?
    /// Discount amount in payout currency.
    public let discountInPayoutCurrency: Double?
    /// Formatted display for the discount amount in payout currency.
    public let discountInPayoutCurrencyDisplay: String?
    /// Indicates if the item is an add-on product.
    public let isAddon: Bool?
    /// Details about the fulfillment of the item. Properties vary by fulfillment type (e.g. license keys, file downloads).
    public let fulfillments: [String: JSONValue]?
    /// Driver information for cross-sell or upsell features.
    public let driver: GetOrdersByIdItemsItemDriver?
    /// Details on withholdings applicable to the item.
    public let withholdings: GetOrdersByIdItemsItemWithholdings?
    /// Prorated change amount for the item in base currency.
    public let proratedItemChangeAmount: Double?
    /// Formatted display for prorated change amount.
    public let proratedItemChangeAmountDisplay: String?
    /// Prorated change amount in payout currency.
    public let proratedItemChangeAmountInPayoutCurrency: Double?
    /// Formatted display for prorated change amount in payout currency.
    public let proratedItemChangeAmountInPayoutCurrencyDisplay: String?
    /// Prorated charge amount in base currency.
    public let proratedItemProratedCharge: Double?
    /// Formatted display for prorated charge amount.
    public let proratedItemProratedChargeDisplay: String?
    /// Prorated charge amount in payout currency.
    public let proratedItemProratedChargeInPayoutCurrency: Double?
    /// Formatted display for prorated charge amount in payout currency.
    public let proratedItemProratedChargeInPayoutCurrencyDisplay: String?
    /// Prorated credit amount in base currency.
    public let proratedItemCreditAmount: Double?
    /// Formatted display for prorated credit amount.
    public let proratedItemCreditAmountDisplay: String?
    /// Prorated credit amount in payout currency.
    public let proratedItemCreditAmountInPayoutCurrency: Double?
    /// Formatted display for prorated credit amount in payout currency.
    public let proratedItemCreditAmountInPayoutCurrencyDisplay: String?
    /// Prorated tax amount in base currency.
    public let proratedItemTaxAmount: Double?
    /// Formatted display for prorated tax amount.
    public let proratedItemTaxAmountDisplay: String?
    /// Prorated tax amount in payout currency.
    public let proratedItemTaxAmountInPayoutCurrency: Double?
    /// Formatted display for prorated tax amount in payout currency.
    public let proratedItemTaxAmountInPayoutCurrencyDisplay: String?
    /// Total prorated amount in base currency.
    public let proratedItemTotal: Double?
    /// Formatted display for prorated total amount.
    public let proratedItemTotalDisplay: String?
    /// Total prorated amount in payout currency.
    public let proratedItemTotalInPayoutCurrency: Double?
    /// Formatted display for prorated total amount in payout currency.
    public let proratedItemTotalInPayoutCurrencyDisplay: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        product: String? = nil,
        quantity: Int? = nil,
        display: String? = nil,
        sku: String? = nil,
        imageUrl: String? = nil,
        shortDisplay: String? = nil,
        subtotal: Double? = nil,
        subtotalDisplay: String? = nil,
        subtotalInPayoutCurrency: Double? = nil,
        subtotalInPayoutCurrencyDisplay: String? = nil,
        discount: Double? = nil,
        discountDisplay: String? = nil,
        discountInPayoutCurrency: Double? = nil,
        discountInPayoutCurrencyDisplay: String? = nil,
        isAddon: Bool? = nil,
        fulfillments: [String: JSONValue]? = nil,
        driver: GetOrdersByIdItemsItemDriver? = nil,
        withholdings: GetOrdersByIdItemsItemWithholdings? = nil,
        proratedItemChangeAmount: Double? = nil,
        proratedItemChangeAmountDisplay: String? = nil,
        proratedItemChangeAmountInPayoutCurrency: Double? = nil,
        proratedItemChangeAmountInPayoutCurrencyDisplay: String? = nil,
        proratedItemProratedCharge: Double? = nil,
        proratedItemProratedChargeDisplay: String? = nil,
        proratedItemProratedChargeInPayoutCurrency: Double? = nil,
        proratedItemProratedChargeInPayoutCurrencyDisplay: String? = nil,
        proratedItemCreditAmount: Double? = nil,
        proratedItemCreditAmountDisplay: String? = nil,
        proratedItemCreditAmountInPayoutCurrency: Double? = nil,
        proratedItemCreditAmountInPayoutCurrencyDisplay: String? = nil,
        proratedItemTaxAmount: Double? = nil,
        proratedItemTaxAmountDisplay: String? = nil,
        proratedItemTaxAmountInPayoutCurrency: Double? = nil,
        proratedItemTaxAmountInPayoutCurrencyDisplay: String? = nil,
        proratedItemTotal: Double? = nil,
        proratedItemTotalDisplay: String? = nil,
        proratedItemTotalInPayoutCurrency: Double? = nil,
        proratedItemTotalInPayoutCurrencyDisplay: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.product = product
        self.quantity = quantity
        self.display = display
        self.sku = sku
        self.imageUrl = imageUrl
        self.shortDisplay = shortDisplay
        self.subtotal = subtotal
        self.subtotalDisplay = subtotalDisplay
        self.subtotalInPayoutCurrency = subtotalInPayoutCurrency
        self.subtotalInPayoutCurrencyDisplay = subtotalInPayoutCurrencyDisplay
        self.discount = discount
        self.discountDisplay = discountDisplay
        self.discountInPayoutCurrency = discountInPayoutCurrency
        self.discountInPayoutCurrencyDisplay = discountInPayoutCurrencyDisplay
        self.isAddon = isAddon
        self.fulfillments = fulfillments
        self.driver = driver
        self.withholdings = withholdings
        self.proratedItemChangeAmount = proratedItemChangeAmount
        self.proratedItemChangeAmountDisplay = proratedItemChangeAmountDisplay
        self.proratedItemChangeAmountInPayoutCurrency = proratedItemChangeAmountInPayoutCurrency
        self.proratedItemChangeAmountInPayoutCurrencyDisplay = proratedItemChangeAmountInPayoutCurrencyDisplay
        self.proratedItemProratedCharge = proratedItemProratedCharge
        self.proratedItemProratedChargeDisplay = proratedItemProratedChargeDisplay
        self.proratedItemProratedChargeInPayoutCurrency = proratedItemProratedChargeInPayoutCurrency
        self.proratedItemProratedChargeInPayoutCurrencyDisplay = proratedItemProratedChargeInPayoutCurrencyDisplay
        self.proratedItemCreditAmount = proratedItemCreditAmount
        self.proratedItemCreditAmountDisplay = proratedItemCreditAmountDisplay
        self.proratedItemCreditAmountInPayoutCurrency = proratedItemCreditAmountInPayoutCurrency
        self.proratedItemCreditAmountInPayoutCurrencyDisplay = proratedItemCreditAmountInPayoutCurrencyDisplay
        self.proratedItemTaxAmount = proratedItemTaxAmount
        self.proratedItemTaxAmountDisplay = proratedItemTaxAmountDisplay
        self.proratedItemTaxAmountInPayoutCurrency = proratedItemTaxAmountInPayoutCurrency
        self.proratedItemTaxAmountInPayoutCurrencyDisplay = proratedItemTaxAmountInPayoutCurrencyDisplay
        self.proratedItemTotal = proratedItemTotal
        self.proratedItemTotalDisplay = proratedItemTotalDisplay
        self.proratedItemTotalInPayoutCurrency = proratedItemTotalInPayoutCurrency
        self.proratedItemTotalInPayoutCurrencyDisplay = proratedItemTotalInPayoutCurrencyDisplay
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.quantity = try container.decodeIfPresent(Int.self, forKey: .quantity)
        self.display = try container.decodeIfPresent(String.self, forKey: .display)
        self.sku = try container.decodeIfPresent(String.self, forKey: .sku)
        self.imageUrl = try container.decodeIfPresent(String.self, forKey: .imageUrl)
        self.shortDisplay = try container.decodeIfPresent(String.self, forKey: .shortDisplay)
        self.subtotal = try container.decodeIfPresent(Double.self, forKey: .subtotal)
        self.subtotalDisplay = try container.decodeIfPresent(String.self, forKey: .subtotalDisplay)
        self.subtotalInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .subtotalInPayoutCurrency)
        self.subtotalInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .subtotalInPayoutCurrencyDisplay)
        self.discount = try container.decodeIfPresent(Double.self, forKey: .discount)
        self.discountDisplay = try container.decodeIfPresent(String.self, forKey: .discountDisplay)
        self.discountInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .discountInPayoutCurrency)
        self.discountInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .discountInPayoutCurrencyDisplay)
        self.isAddon = try container.decodeIfPresent(Bool.self, forKey: .isAddon)
        self.fulfillments = try container.decodeIfPresent([String: JSONValue].self, forKey: .fulfillments)
        self.driver = try container.decodeIfPresent(GetOrdersByIdItemsItemDriver.self, forKey: .driver)
        self.withholdings = try container.decodeIfPresent(GetOrdersByIdItemsItemWithholdings.self, forKey: .withholdings)
        self.proratedItemChangeAmount = try container.decodeIfPresent(Double.self, forKey: .proratedItemChangeAmount)
        self.proratedItemChangeAmountDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemChangeAmountDisplay)
        self.proratedItemChangeAmountInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .proratedItemChangeAmountInPayoutCurrency)
        self.proratedItemChangeAmountInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemChangeAmountInPayoutCurrencyDisplay)
        self.proratedItemProratedCharge = try container.decodeIfPresent(Double.self, forKey: .proratedItemProratedCharge)
        self.proratedItemProratedChargeDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemProratedChargeDisplay)
        self.proratedItemProratedChargeInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .proratedItemProratedChargeInPayoutCurrency)
        self.proratedItemProratedChargeInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemProratedChargeInPayoutCurrencyDisplay)
        self.proratedItemCreditAmount = try container.decodeIfPresent(Double.self, forKey: .proratedItemCreditAmount)
        self.proratedItemCreditAmountDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemCreditAmountDisplay)
        self.proratedItemCreditAmountInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .proratedItemCreditAmountInPayoutCurrency)
        self.proratedItemCreditAmountInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemCreditAmountInPayoutCurrencyDisplay)
        self.proratedItemTaxAmount = try container.decodeIfPresent(Double.self, forKey: .proratedItemTaxAmount)
        self.proratedItemTaxAmountDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemTaxAmountDisplay)
        self.proratedItemTaxAmountInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .proratedItemTaxAmountInPayoutCurrency)
        self.proratedItemTaxAmountInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemTaxAmountInPayoutCurrencyDisplay)
        self.proratedItemTotal = try container.decodeIfPresent(Double.self, forKey: .proratedItemTotal)
        self.proratedItemTotalDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemTotalDisplay)
        self.proratedItemTotalInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .proratedItemTotalInPayoutCurrency)
        self.proratedItemTotalInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemTotalInPayoutCurrencyDisplay)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeIfPresent(self.quantity, forKey: .quantity)
        try container.encodeIfPresent(self.display, forKey: .display)
        try container.encodeIfPresent(self.sku, forKey: .sku)
        try container.encodeIfPresent(self.imageUrl, forKey: .imageUrl)
        try container.encodeIfPresent(self.shortDisplay, forKey: .shortDisplay)
        try container.encodeIfPresent(self.subtotal, forKey: .subtotal)
        try container.encodeIfPresent(self.subtotalDisplay, forKey: .subtotalDisplay)
        try container.encodeIfPresent(self.subtotalInPayoutCurrency, forKey: .subtotalInPayoutCurrency)
        try container.encodeIfPresent(self.subtotalInPayoutCurrencyDisplay, forKey: .subtotalInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.discount, forKey: .discount)
        try container.encodeIfPresent(self.discountDisplay, forKey: .discountDisplay)
        try container.encodeIfPresent(self.discountInPayoutCurrency, forKey: .discountInPayoutCurrency)
        try container.encodeIfPresent(self.discountInPayoutCurrencyDisplay, forKey: .discountInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.isAddon, forKey: .isAddon)
        try container.encodeIfPresent(self.fulfillments, forKey: .fulfillments)
        try container.encodeIfPresent(self.driver, forKey: .driver)
        try container.encodeIfPresent(self.withholdings, forKey: .withholdings)
        try container.encodeIfPresent(self.proratedItemChangeAmount, forKey: .proratedItemChangeAmount)
        try container.encodeIfPresent(self.proratedItemChangeAmountDisplay, forKey: .proratedItemChangeAmountDisplay)
        try container.encodeIfPresent(self.proratedItemChangeAmountInPayoutCurrency, forKey: .proratedItemChangeAmountInPayoutCurrency)
        try container.encodeIfPresent(self.proratedItemChangeAmountInPayoutCurrencyDisplay, forKey: .proratedItemChangeAmountInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.proratedItemProratedCharge, forKey: .proratedItemProratedCharge)
        try container.encodeIfPresent(self.proratedItemProratedChargeDisplay, forKey: .proratedItemProratedChargeDisplay)
        try container.encodeIfPresent(self.proratedItemProratedChargeInPayoutCurrency, forKey: .proratedItemProratedChargeInPayoutCurrency)
        try container.encodeIfPresent(self.proratedItemProratedChargeInPayoutCurrencyDisplay, forKey: .proratedItemProratedChargeInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.proratedItemCreditAmount, forKey: .proratedItemCreditAmount)
        try container.encodeIfPresent(self.proratedItemCreditAmountDisplay, forKey: .proratedItemCreditAmountDisplay)
        try container.encodeIfPresent(self.proratedItemCreditAmountInPayoutCurrency, forKey: .proratedItemCreditAmountInPayoutCurrency)
        try container.encodeIfPresent(self.proratedItemCreditAmountInPayoutCurrencyDisplay, forKey: .proratedItemCreditAmountInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.proratedItemTaxAmount, forKey: .proratedItemTaxAmount)
        try container.encodeIfPresent(self.proratedItemTaxAmountDisplay, forKey: .proratedItemTaxAmountDisplay)
        try container.encodeIfPresent(self.proratedItemTaxAmountInPayoutCurrency, forKey: .proratedItemTaxAmountInPayoutCurrency)
        try container.encodeIfPresent(self.proratedItemTaxAmountInPayoutCurrencyDisplay, forKey: .proratedItemTaxAmountInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.proratedItemTotal, forKey: .proratedItemTotal)
        try container.encodeIfPresent(self.proratedItemTotalDisplay, forKey: .proratedItemTotalDisplay)
        try container.encodeIfPresent(self.proratedItemTotalInPayoutCurrency, forKey: .proratedItemTotalInPayoutCurrency)
        try container.encodeIfPresent(self.proratedItemTotalInPayoutCurrencyDisplay, forKey: .proratedItemTotalInPayoutCurrencyDisplay)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case product
        case quantity
        case display
        case sku
        case imageUrl
        case shortDisplay
        case subtotal
        case subtotalDisplay
        case subtotalInPayoutCurrency
        case subtotalInPayoutCurrencyDisplay
        case discount
        case discountDisplay
        case discountInPayoutCurrency
        case discountInPayoutCurrencyDisplay
        case isAddon
        case fulfillments
        case driver
        case withholdings
        case proratedItemChangeAmount
        case proratedItemChangeAmountDisplay
        case proratedItemChangeAmountInPayoutCurrency
        case proratedItemChangeAmountInPayoutCurrencyDisplay
        case proratedItemProratedCharge
        case proratedItemProratedChargeDisplay
        case proratedItemProratedChargeInPayoutCurrency
        case proratedItemProratedChargeInPayoutCurrencyDisplay
        case proratedItemCreditAmount
        case proratedItemCreditAmountDisplay
        case proratedItemCreditAmountInPayoutCurrency
        case proratedItemCreditAmountInPayoutCurrencyDisplay
        case proratedItemTaxAmount
        case proratedItemTaxAmountDisplay
        case proratedItemTaxAmountInPayoutCurrency
        case proratedItemTaxAmountInPayoutCurrencyDisplay
        case proratedItemTotal
        case proratedItemTotalDisplay
        case proratedItemTotalInPayoutCurrency
        case proratedItemTotalInPayoutCurrencyDisplay
    }
}