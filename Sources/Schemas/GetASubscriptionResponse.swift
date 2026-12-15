import Foundation

/// Response schema containing detailed subscription information.
public struct GetASubscriptionResponse: Codable, Hashable, Sendable {
    /// Unique identifier for the subscription.
    public let id: String?
    /// Identifier for the subscription, same as `id`.
    public let subscription: String?
    /// Indicates if the subscription is active.
    public let active: Bool?
    /// Current state of the subscription (e.g., trial, active, canceled).
    public let state: String?
    /// Indicates if the buyer can pause the subscription.
    public let isSubscriptionEligibleForPauseByBuyer: Bool?
    /// Indicates if a pause is scheduled for the subscription.
    public let isPauseScheduled: Bool?
    /// Timestamp of the last change to the subscription in milliseconds.
    public let changed: Int64?
    /// Value of the last change timestamp in milliseconds.
    public let changedValue: Int64?
    /// Value of the last change timestamp in seconds.
    public let changedInSeconds: Int64?
    /// Human-readable display of the last change date.
    public let changedDisplay: String?
    /// Indicates if the subscription is live or in test mode.
    public let live: Bool?
    /// Reason for payment decline, if applicable.
    public let declineReason: String?
    /// The payment method associated with the subscription.
    public let paymentMethod: String?
    /// Expiry date of the payment method in MM/YY format.
    public let expiry: String?
    /// Last four digits of the payment card.
    public let cardEnding: String?
    /// Type of payment card used (e.g., VISA, Mastercard).
    public let cardType: String?
    /// Currency used for subscription billing.
    public let currency: String?
    /// Account ID associated with the subscription.
    public let account: String?
    /// Product path of the subscription.
    public let product: String?
    /// SKU of the subscription product.
    public let sku: String?
    /// Display name of the subscription product.
    public let display: String?
    /// Quantity of the subscription product.
    public let quantity: Int?
    /// Indicates if the subscription is ad-hoc.
    public let adhoc: Bool?
    /// Indicates if the subscription is set to auto-renew.
    public let autoRenew: Bool?
    /// Price of the subscription.
    public let price: Double?
    /// Human-readable display of the subscription price.
    public let priceDisplay: String?
    /// Subscription price in the payout currency.
    public let priceInPayoutCurrency: Double?
    /// Human-readable display of the subscription price in payout currency.
    public let priceInPayoutCurrencyDisplay: String?
    /// Discount amount applied to the subscription.
    public let discount: Double?
    /// Human-readable display of the discount amount.
    public let discountDisplay: String?
    /// Discount amount in the payout currency.
    public let discountInPayoutCurrency: Double?
    /// Human-readable display of the discount in payout currency.
    public let discountInPayoutCurrencyDisplay: String?
    /// Subtotal amount of the subscription.
    public let subtotal: Double?
    /// Human-readable display of the subscription subtotal.
    public let subtotalDisplay: String?
    /// Subtotal amount in the payout currency.
    public let subtotalInPayoutCurrency: Double?
    /// Human-readable display of the subtotal in payout currency.
    public let subtotalInPayoutCurrencyDisplay: String?
    /// Custom attributes associated with the subscription.
    public let attributes: [String: String]?
    /// Add-ons associated with the subscription.
    public let addons: [GetASubscriptionResponseAddonsItem]?
    /// The next charge date for the subscription (epoch time in milliseconds), or `null` when no further charge is scheduled.
    public let nextChargeDate: Nullable<Int64>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        subscription: String? = nil,
        active: Bool? = nil,
        state: String? = nil,
        isSubscriptionEligibleForPauseByBuyer: Bool? = nil,
        isPauseScheduled: Bool? = nil,
        changed: Int64? = nil,
        changedValue: Int64? = nil,
        changedInSeconds: Int64? = nil,
        changedDisplay: String? = nil,
        live: Bool? = nil,
        declineReason: String? = nil,
        paymentMethod: String? = nil,
        expiry: String? = nil,
        cardEnding: String? = nil,
        cardType: String? = nil,
        currency: String? = nil,
        account: String? = nil,
        product: String? = nil,
        sku: String? = nil,
        display: String? = nil,
        quantity: Int? = nil,
        adhoc: Bool? = nil,
        autoRenew: Bool? = nil,
        price: Double? = nil,
        priceDisplay: String? = nil,
        priceInPayoutCurrency: Double? = nil,
        priceInPayoutCurrencyDisplay: String? = nil,
        discount: Double? = nil,
        discountDisplay: String? = nil,
        discountInPayoutCurrency: Double? = nil,
        discountInPayoutCurrencyDisplay: String? = nil,
        subtotal: Double? = nil,
        subtotalDisplay: String? = nil,
        subtotalInPayoutCurrency: Double? = nil,
        subtotalInPayoutCurrencyDisplay: String? = nil,
        attributes: [String: String]? = nil,
        addons: [GetASubscriptionResponseAddonsItem]? = nil,
        nextChargeDate: Nullable<Int64>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.subscription = subscription
        self.active = active
        self.state = state
        self.isSubscriptionEligibleForPauseByBuyer = isSubscriptionEligibleForPauseByBuyer
        self.isPauseScheduled = isPauseScheduled
        self.changed = changed
        self.changedValue = changedValue
        self.changedInSeconds = changedInSeconds
        self.changedDisplay = changedDisplay
        self.live = live
        self.declineReason = declineReason
        self.paymentMethod = paymentMethod
        self.expiry = expiry
        self.cardEnding = cardEnding
        self.cardType = cardType
        self.currency = currency
        self.account = account
        self.product = product
        self.sku = sku
        self.display = display
        self.quantity = quantity
        self.adhoc = adhoc
        self.autoRenew = autoRenew
        self.price = price
        self.priceDisplay = priceDisplay
        self.priceInPayoutCurrency = priceInPayoutCurrency
        self.priceInPayoutCurrencyDisplay = priceInPayoutCurrencyDisplay
        self.discount = discount
        self.discountDisplay = discountDisplay
        self.discountInPayoutCurrency = discountInPayoutCurrency
        self.discountInPayoutCurrencyDisplay = discountInPayoutCurrencyDisplay
        self.subtotal = subtotal
        self.subtotalDisplay = subtotalDisplay
        self.subtotalInPayoutCurrency = subtotalInPayoutCurrency
        self.subtotalInPayoutCurrencyDisplay = subtotalInPayoutCurrencyDisplay
        self.attributes = attributes
        self.addons = addons
        self.nextChargeDate = nextChargeDate
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.subscription = try container.decodeIfPresent(String.self, forKey: .subscription)
        self.active = try container.decodeIfPresent(Bool.self, forKey: .active)
        self.state = try container.decodeIfPresent(String.self, forKey: .state)
        self.isSubscriptionEligibleForPauseByBuyer = try container.decodeIfPresent(Bool.self, forKey: .isSubscriptionEligibleForPauseByBuyer)
        self.isPauseScheduled = try container.decodeIfPresent(Bool.self, forKey: .isPauseScheduled)
        self.changed = try container.decodeIfPresent(Int64.self, forKey: .changed)
        self.changedValue = try container.decodeIfPresent(Int64.self, forKey: .changedValue)
        self.changedInSeconds = try container.decodeIfPresent(Int64.self, forKey: .changedInSeconds)
        self.changedDisplay = try container.decodeIfPresent(String.self, forKey: .changedDisplay)
        self.live = try container.decodeIfPresent(Bool.self, forKey: .live)
        self.declineReason = try container.decodeIfPresent(String.self, forKey: .declineReason)
        self.paymentMethod = try container.decodeIfPresent(String.self, forKey: .paymentMethod)
        self.expiry = try container.decodeIfPresent(String.self, forKey: .expiry)
        self.cardEnding = try container.decodeIfPresent(String.self, forKey: .cardEnding)
        self.cardType = try container.decodeIfPresent(String.self, forKey: .cardType)
        self.currency = try container.decodeIfPresent(String.self, forKey: .currency)
        self.account = try container.decodeIfPresent(String.self, forKey: .account)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.sku = try container.decodeIfPresent(String.self, forKey: .sku)
        self.display = try container.decodeIfPresent(String.self, forKey: .display)
        self.quantity = try container.decodeIfPresent(Int.self, forKey: .quantity)
        self.adhoc = try container.decodeIfPresent(Bool.self, forKey: .adhoc)
        self.autoRenew = try container.decodeIfPresent(Bool.self, forKey: .autoRenew)
        self.price = try container.decodeIfPresent(Double.self, forKey: .price)
        self.priceDisplay = try container.decodeIfPresent(String.self, forKey: .priceDisplay)
        self.priceInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .priceInPayoutCurrency)
        self.priceInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .priceInPayoutCurrencyDisplay)
        self.discount = try container.decodeIfPresent(Double.self, forKey: .discount)
        self.discountDisplay = try container.decodeIfPresent(String.self, forKey: .discountDisplay)
        self.discountInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .discountInPayoutCurrency)
        self.discountInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .discountInPayoutCurrencyDisplay)
        self.subtotal = try container.decodeIfPresent(Double.self, forKey: .subtotal)
        self.subtotalDisplay = try container.decodeIfPresent(String.self, forKey: .subtotalDisplay)
        self.subtotalInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .subtotalInPayoutCurrency)
        self.subtotalInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .subtotalInPayoutCurrencyDisplay)
        self.attributes = try container.decodeIfPresent([String: String].self, forKey: .attributes)
        self.addons = try container.decodeIfPresent([GetASubscriptionResponseAddonsItem].self, forKey: .addons)
        self.nextChargeDate = try container.decodeNullableIfPresent(Int64.self, forKey: .nextChargeDate)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.active, forKey: .active)
        try container.encodeIfPresent(self.state, forKey: .state)
        try container.encodeIfPresent(self.isSubscriptionEligibleForPauseByBuyer, forKey: .isSubscriptionEligibleForPauseByBuyer)
        try container.encodeIfPresent(self.isPauseScheduled, forKey: .isPauseScheduled)
        try container.encodeIfPresent(self.changed, forKey: .changed)
        try container.encodeIfPresent(self.changedValue, forKey: .changedValue)
        try container.encodeIfPresent(self.changedInSeconds, forKey: .changedInSeconds)
        try container.encodeIfPresent(self.changedDisplay, forKey: .changedDisplay)
        try container.encodeIfPresent(self.live, forKey: .live)
        try container.encodeIfPresent(self.declineReason, forKey: .declineReason)
        try container.encodeIfPresent(self.paymentMethod, forKey: .paymentMethod)
        try container.encodeIfPresent(self.expiry, forKey: .expiry)
        try container.encodeIfPresent(self.cardEnding, forKey: .cardEnding)
        try container.encodeIfPresent(self.cardType, forKey: .cardType)
        try container.encodeIfPresent(self.currency, forKey: .currency)
        try container.encodeIfPresent(self.account, forKey: .account)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeIfPresent(self.sku, forKey: .sku)
        try container.encodeIfPresent(self.display, forKey: .display)
        try container.encodeIfPresent(self.quantity, forKey: .quantity)
        try container.encodeIfPresent(self.adhoc, forKey: .adhoc)
        try container.encodeIfPresent(self.autoRenew, forKey: .autoRenew)
        try container.encodeIfPresent(self.price, forKey: .price)
        try container.encodeIfPresent(self.priceDisplay, forKey: .priceDisplay)
        try container.encodeIfPresent(self.priceInPayoutCurrency, forKey: .priceInPayoutCurrency)
        try container.encodeIfPresent(self.priceInPayoutCurrencyDisplay, forKey: .priceInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.discount, forKey: .discount)
        try container.encodeIfPresent(self.discountDisplay, forKey: .discountDisplay)
        try container.encodeIfPresent(self.discountInPayoutCurrency, forKey: .discountInPayoutCurrency)
        try container.encodeIfPresent(self.discountInPayoutCurrencyDisplay, forKey: .discountInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.subtotal, forKey: .subtotal)
        try container.encodeIfPresent(self.subtotalDisplay, forKey: .subtotalDisplay)
        try container.encodeIfPresent(self.subtotalInPayoutCurrency, forKey: .subtotalInPayoutCurrency)
        try container.encodeIfPresent(self.subtotalInPayoutCurrencyDisplay, forKey: .subtotalInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.attributes, forKey: .attributes)
        try container.encodeIfPresent(self.addons, forKey: .addons)
        try container.encodeNullableIfPresent(self.nextChargeDate, forKey: .nextChargeDate)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case subscription
        case active
        case state
        case isSubscriptionEligibleForPauseByBuyer
        case isPauseScheduled
        case changed
        case changedValue
        case changedInSeconds
        case changedDisplay
        case live
        case declineReason
        case paymentMethod
        case expiry
        case cardEnding
        case cardType
        case currency
        case account
        case product
        case sku
        case display
        case quantity
        case adhoc
        case autoRenew
        case price
        case priceDisplay
        case priceInPayoutCurrency
        case priceInPayoutCurrencyDisplay
        case discount
        case discountDisplay
        case discountInPayoutCurrency
        case discountInPayoutCurrencyDisplay
        case subtotal
        case subtotalDisplay
        case subtotalInPayoutCurrency
        case subtotalInPayoutCurrencyDisplay
        case attributes
        case addons
        case nextChargeDate
    }
}