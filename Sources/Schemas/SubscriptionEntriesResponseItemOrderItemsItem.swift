import Foundation

public struct SubscriptionEntriesResponseItemOrderItemsItem: Codable, Hashable, Sendable {
    /// Product identifier for the item.
    public let product: String?
    /// Quantity of the product in the order.
    public let quantity: Int?
    /// Display name of the product.
    public let display: String?
    /// Stock Keeping Unit (SKU) of the product.
    public let sku: String?
    /// URL for the product image.
    public let imageUrl: Nullable<String>?
    /// Shortened display name of the product.
    public let shortDisplay: String?
    /// Subtotal price for the product.
    public let subtotal: Float?
    /// Subtotal price displayed in currency format.
    public let subtotalDisplay: String?
    /// Subtotal in payout currency.
    public let subtotalInPayoutCurrency: Float?
    /// Subtotal in payout currency format.
    public let subtotalInPayoutCurrencyDisplay: String?
    /// Additional attributes of the product.
    public let attributes: SubscriptionEntriesResponseItemOrderItemsItemAttributes?
    /// Discount applied to the item.
    public let discount: Float?
    /// Display format of the discount.
    public let discountDisplay: String?
    /// Discount amount in payout currency.
    public let discountInPayoutCurrency: Float?
    /// Display of the discount in payout currency format.
    public let discountInPayoutCurrencyDisplay: String?
    /// Indicates if the item is a subscription.
    public let isSubscription: Bool?
    /// Subscription identifier associated with the item.
    public let subscription: String?
    /// Fulfillment details for the item.
    public let fulfillments: SubscriptionEntriesResponseItemOrderItemsItemFulfillments?
    /// Withholding details for the item.
    public let withholdings: SubscriptionEntriesResponseItemOrderItemsItemWithholdings?
    /// Prorated change amount for the item.
    public let proratedItemChangeAmount: Float?
    /// Prorated change amount display format.
    public let proratedItemChangeAmountDisplay: String?
    /// Prorated change amount in payout currency.
    public let proratedItemChangeAmountInPayoutCurrency: Float?
    /// Display format of the prorated change amount in payout currency.
    public let proratedItemChangeAmountInPayoutCurrencyDisplay: String?
    /// Total prorated charge for the item.
    public let proratedItemProratedCharge: Float?
    /// Prorated charge display format.
    public let proratedItemProratedChargeDisplay: String?
    /// Prorated charge in payout currency.
    public let proratedItemProratedChargeInPayoutCurrency: Float?
    /// Display format of prorated charge in payout currency.
    public let proratedItemProratedChargeInPayoutCurrencyDisplay: String?
    /// Total credit amount for the item.
    public let proratedItemCreditAmount: Float?
    /// Display format of the total credit amount.
    public let proratedItemCreditAmountDisplay: String?
    /// Credit amount in payout currency.
    public let proratedItemCreditAmountInPayoutCurrency: Float?
    /// Display format of the credit amount in payout currency.
    public let proratedItemCreditAmountInPayoutCurrencyDisplay: String?
    /// Tax amount for the prorated item.
    public let proratedItemTaxAmount: Float?
    /// Tax amount display format.
    public let proratedItemTaxAmountDisplay: String?
    /// Tax amount in payout currency.
    public let proratedItemTaxAmountInPayoutCurrency: Float?
    /// Display format of tax amount in payout currency.
    public let proratedItemTaxAmountInPayoutCurrencyDisplay: String?
    /// Total prorated amount for the item.
    public let proratedItemTotal: Float?
    /// Total prorated amount display format.
    public let proratedItemTotalDisplay: String?
    /// Total prorated amount in payout currency.
    public let proratedItemTotalInPayoutCurrency: Float?
    /// Display format of the prorated total in payout currency.
    public let proratedItemTotalInPayoutCurrencyDisplay: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        product: String? = nil,
        quantity: Int? = nil,
        display: String? = nil,
        sku: String? = nil,
        imageUrl: Nullable<String>? = nil,
        shortDisplay: String? = nil,
        subtotal: Float? = nil,
        subtotalDisplay: String? = nil,
        subtotalInPayoutCurrency: Float? = nil,
        subtotalInPayoutCurrencyDisplay: String? = nil,
        attributes: SubscriptionEntriesResponseItemOrderItemsItemAttributes? = nil,
        discount: Float? = nil,
        discountDisplay: String? = nil,
        discountInPayoutCurrency: Float? = nil,
        discountInPayoutCurrencyDisplay: String? = nil,
        isSubscription: Bool? = nil,
        subscription: String? = nil,
        fulfillments: SubscriptionEntriesResponseItemOrderItemsItemFulfillments? = nil,
        withholdings: SubscriptionEntriesResponseItemOrderItemsItemWithholdings? = nil,
        proratedItemChangeAmount: Float? = nil,
        proratedItemChangeAmountDisplay: String? = nil,
        proratedItemChangeAmountInPayoutCurrency: Float? = nil,
        proratedItemChangeAmountInPayoutCurrencyDisplay: String? = nil,
        proratedItemProratedCharge: Float? = nil,
        proratedItemProratedChargeDisplay: String? = nil,
        proratedItemProratedChargeInPayoutCurrency: Float? = nil,
        proratedItemProratedChargeInPayoutCurrencyDisplay: String? = nil,
        proratedItemCreditAmount: Float? = nil,
        proratedItemCreditAmountDisplay: String? = nil,
        proratedItemCreditAmountInPayoutCurrency: Float? = nil,
        proratedItemCreditAmountInPayoutCurrencyDisplay: String? = nil,
        proratedItemTaxAmount: Float? = nil,
        proratedItemTaxAmountDisplay: String? = nil,
        proratedItemTaxAmountInPayoutCurrency: Float? = nil,
        proratedItemTaxAmountInPayoutCurrencyDisplay: String? = nil,
        proratedItemTotal: Float? = nil,
        proratedItemTotalDisplay: String? = nil,
        proratedItemTotalInPayoutCurrency: Float? = nil,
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
        self.attributes = attributes
        self.discount = discount
        self.discountDisplay = discountDisplay
        self.discountInPayoutCurrency = discountInPayoutCurrency
        self.discountInPayoutCurrencyDisplay = discountInPayoutCurrencyDisplay
        self.isSubscription = isSubscription
        self.subscription = subscription
        self.fulfillments = fulfillments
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
        self.imageUrl = try container.decodeNullableIfPresent(String.self, forKey: .imageUrl)
        self.shortDisplay = try container.decodeIfPresent(String.self, forKey: .shortDisplay)
        self.subtotal = try container.decodeIfPresent(Float.self, forKey: .subtotal)
        self.subtotalDisplay = try container.decodeIfPresent(String.self, forKey: .subtotalDisplay)
        self.subtotalInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .subtotalInPayoutCurrency)
        self.subtotalInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .subtotalInPayoutCurrencyDisplay)
        self.attributes = try container.decodeIfPresent(SubscriptionEntriesResponseItemOrderItemsItemAttributes.self, forKey: .attributes)
        self.discount = try container.decodeIfPresent(Float.self, forKey: .discount)
        self.discountDisplay = try container.decodeIfPresent(String.self, forKey: .discountDisplay)
        self.discountInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .discountInPayoutCurrency)
        self.discountInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .discountInPayoutCurrencyDisplay)
        self.isSubscription = try container.decodeIfPresent(Bool.self, forKey: .isSubscription)
        self.subscription = try container.decodeIfPresent(String.self, forKey: .subscription)
        self.fulfillments = try container.decodeIfPresent(SubscriptionEntriesResponseItemOrderItemsItemFulfillments.self, forKey: .fulfillments)
        self.withholdings = try container.decodeIfPresent(SubscriptionEntriesResponseItemOrderItemsItemWithholdings.self, forKey: .withholdings)
        self.proratedItemChangeAmount = try container.decodeIfPresent(Float.self, forKey: .proratedItemChangeAmount)
        self.proratedItemChangeAmountDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemChangeAmountDisplay)
        self.proratedItemChangeAmountInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .proratedItemChangeAmountInPayoutCurrency)
        self.proratedItemChangeAmountInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemChangeAmountInPayoutCurrencyDisplay)
        self.proratedItemProratedCharge = try container.decodeIfPresent(Float.self, forKey: .proratedItemProratedCharge)
        self.proratedItemProratedChargeDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemProratedChargeDisplay)
        self.proratedItemProratedChargeInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .proratedItemProratedChargeInPayoutCurrency)
        self.proratedItemProratedChargeInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemProratedChargeInPayoutCurrencyDisplay)
        self.proratedItemCreditAmount = try container.decodeIfPresent(Float.self, forKey: .proratedItemCreditAmount)
        self.proratedItemCreditAmountDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemCreditAmountDisplay)
        self.proratedItemCreditAmountInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .proratedItemCreditAmountInPayoutCurrency)
        self.proratedItemCreditAmountInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemCreditAmountInPayoutCurrencyDisplay)
        self.proratedItemTaxAmount = try container.decodeIfPresent(Float.self, forKey: .proratedItemTaxAmount)
        self.proratedItemTaxAmountDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemTaxAmountDisplay)
        self.proratedItemTaxAmountInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .proratedItemTaxAmountInPayoutCurrency)
        self.proratedItemTaxAmountInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemTaxAmountInPayoutCurrencyDisplay)
        self.proratedItemTotal = try container.decodeIfPresent(Float.self, forKey: .proratedItemTotal)
        self.proratedItemTotalDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemTotalDisplay)
        self.proratedItemTotalInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .proratedItemTotalInPayoutCurrency)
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
        try container.encodeNullableIfPresent(self.imageUrl, forKey: .imageUrl)
        try container.encodeIfPresent(self.shortDisplay, forKey: .shortDisplay)
        try container.encodeIfPresent(self.subtotal, forKey: .subtotal)
        try container.encodeIfPresent(self.subtotalDisplay, forKey: .subtotalDisplay)
        try container.encodeIfPresent(self.subtotalInPayoutCurrency, forKey: .subtotalInPayoutCurrency)
        try container.encodeIfPresent(self.subtotalInPayoutCurrencyDisplay, forKey: .subtotalInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.attributes, forKey: .attributes)
        try container.encodeIfPresent(self.discount, forKey: .discount)
        try container.encodeIfPresent(self.discountDisplay, forKey: .discountDisplay)
        try container.encodeIfPresent(self.discountInPayoutCurrency, forKey: .discountInPayoutCurrency)
        try container.encodeIfPresent(self.discountInPayoutCurrencyDisplay, forKey: .discountInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.isSubscription, forKey: .isSubscription)
        try container.encodeIfPresent(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.fulfillments, forKey: .fulfillments)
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
        case attributes
        case discount
        case discountDisplay
        case discountInPayoutCurrency
        case discountInPayoutCurrencyDisplay
        case isSubscription
        case subscription
        case fulfillments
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