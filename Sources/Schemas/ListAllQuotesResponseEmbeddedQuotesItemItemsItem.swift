import Foundation

public struct ListAllQuotesResponseEmbeddedQuotesItemItemsItem: Codable, Hashable, Sendable {
    /// Product identifier or name.
    public let product: String?
    /// Custom key-value pairs set on this quote item. Returns `null` when no attributes were set.
    public let attributes: Nullable<[String: Nullable<String>]>?
    /// Indicates if the price is custom.
    public let customPrice: Bool?
    /// Display name for the product.
    public let display: String?
    /// Image filename or URL, if applicable.
    public let image: Nullable<String>?
    /// Number of intervals (e.g., for a subscription).
    public let intervalCount: Nullable<String>?
    /// Billing period for the product (e.g., Monthly).
    public let period: Nullable<String>?
    /// Number of days in the billing period.
    public let periodDays: Nullable<String>?
    /// Quantity of the product.
    public let quantity: Int?
    /// Array of product(s) into which this item can renew.
    public let renewIntoProducts: [ListAllQuotesResponseEmbeddedQuotesItemItemsItemRenewIntoProductsItem]?
    /// Tax details for this item.
    public let taxes: [ListAllQuotesResponseEmbeddedQuotesItemItemsItemTaxesItem]?
    /// Number of trial days, if applicable.
    public let trialDays: Nullable<Int>?
    /// Indicates if the item is a subscription.
    public let subscription: Bool?
    /// Trial price per unit, if applicable.
    public let unitTrialPrice: Double?
    /// Trial price without tax, if any.
    public let trialPriceWithoutTax: Nullable<Double>?
    /// Extended price for the trial, if any.
    public let trialExtendedPrice: Nullable<Double>?
    /// Extended trial price without tax.
    public let trialExtendedPriceWithoutTax: Nullable<Double>?
    /// Tax per unit during trial.
    public let trialUnitTax: Nullable<Double>?
    /// Extended trial tax, if any.
    public let trialExtendedTax: Nullable<Double>?
    /// Driver or source reference, if any.
    public let driver: Nullable<String>?
    /// Additional type info.
    public let type: Nullable<String>?
    /// Discount per unit from a coupon.
    public let unitCouponDiscount: Double?
    /// Display format of coupon discount per unit.
    public let unitCouponDiscountDisplay: String?
    /// Coupon discount in the payout currency.
    public let unitCouponDiscountInPayoutCurrency: Double?
    /// Display format of the coupon discount in payout currency.
    public let unitCouponDiscountInPayoutCurrencyDisplay: String?
    /// Amount of discount per unit in base currency.
    public let unitDiscount: Double?
    /// Per-unit discount before tax.
    public let unitDiscountWithoutTax: Double?
    /// Formatted display of the discount per unit.
    public let unitDiscountDisplay: String?
    /// Per-unit discount in payout currency.
    public let unitDiscountInPayoutCurrency: Double?
    /// Display format of the discount in payout currency.
    public let unitDiscountInPayoutCurrencyDisplay: String?
    /// List price per unit in the base currency.
    public let unitListPrice: Double?
    /// Formatted display of the list price per unit in base currency.
    public let unitListPriceDisplay: String?
    /// Per-unit list price in payout currency.
    public let unitListPriceInPayoutCurrency: Double?
    /// Formatted display of the list price in payout currency.
    public let unitListPriceInPayoutCurrencyDisplay: String?
    /// Final price per unit in base currency.
    public let unitPrice: Double?
    /// Formatted display of the final unit price.
    public let unitPriceDisplay: String?
    /// Final price per unit in the payout currency.
    public let unitPriceInPayoutCurrency: Double?
    /// Formatted display of the final unit price in payout currency.
    public let unitPriceInPayoutCurrencyDisplay: String?
    /// Final unit price without tax.
    public let unitPriceWithoutTax: Double?
    /// Formatted display of the unit price without tax.
    public let unitPriceWithoutTaxDisplay: String?
    /// Original list price per unit before tax.
    public let unitListPriceWithoutTax: Double?
    /// Formatted display of the list price before tax.
    public let unitListPriceWithoutTaxDisplay: String?
    /// Gross mode option, if applicable.
    public let grossModeOption: Nullable<String>?
    /// Whether tax is NET or GROSS for this item.
    public let taxMode: String?
    /// Detailed breakdown of the item's pricing.
    public let priceDetail: ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetail?
    /// Determines how quantity changes are handled.
    public let quantityBehavior: String?
    /// Default quantity if none is specified.
    public let quantityDefault: Int?
    /// Number of intervals the discount remains valid.
    public let discountDuration: Int?
    /// Cancellation policy (e.g., AFTER_LAST_NOTIFICATION).
    public let cancellationChoice: String?
    /// Whether a new subscription term should begin.
    public let startNewTerm: Bool?
    /// Indicates if subscription cancellation is disabled.
    public let subscriptionCancelDisabled: Bool?
    /// Notification rules for different events.
    public let notifications: [ListAllQuotesResponseEmbeddedQuotesItemItemsItemNotificationsItem]?
    /// Localized display and summary of the product.
    public let productDescriptions: ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptions?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        product: String? = nil,
        attributes: Nullable<[String: Nullable<String>]>? = nil,
        customPrice: Bool? = nil,
        display: String? = nil,
        image: Nullable<String>? = nil,
        intervalCount: Nullable<String>? = nil,
        period: Nullable<String>? = nil,
        periodDays: Nullable<String>? = nil,
        quantity: Int? = nil,
        renewIntoProducts: [ListAllQuotesResponseEmbeddedQuotesItemItemsItemRenewIntoProductsItem]? = nil,
        taxes: [ListAllQuotesResponseEmbeddedQuotesItemItemsItemTaxesItem]? = nil,
        trialDays: Nullable<Int>? = nil,
        subscription: Bool? = nil,
        unitTrialPrice: Double? = nil,
        trialPriceWithoutTax: Nullable<Double>? = nil,
        trialExtendedPrice: Nullable<Double>? = nil,
        trialExtendedPriceWithoutTax: Nullable<Double>? = nil,
        trialUnitTax: Nullable<Double>? = nil,
        trialExtendedTax: Nullable<Double>? = nil,
        driver: Nullable<String>? = nil,
        type: Nullable<String>? = nil,
        unitCouponDiscount: Double? = nil,
        unitCouponDiscountDisplay: String? = nil,
        unitCouponDiscountInPayoutCurrency: Double? = nil,
        unitCouponDiscountInPayoutCurrencyDisplay: String? = nil,
        unitDiscount: Double? = nil,
        unitDiscountWithoutTax: Double? = nil,
        unitDiscountDisplay: String? = nil,
        unitDiscountInPayoutCurrency: Double? = nil,
        unitDiscountInPayoutCurrencyDisplay: String? = nil,
        unitListPrice: Double? = nil,
        unitListPriceDisplay: String? = nil,
        unitListPriceInPayoutCurrency: Double? = nil,
        unitListPriceInPayoutCurrencyDisplay: String? = nil,
        unitPrice: Double? = nil,
        unitPriceDisplay: String? = nil,
        unitPriceInPayoutCurrency: Double? = nil,
        unitPriceInPayoutCurrencyDisplay: String? = nil,
        unitPriceWithoutTax: Double? = nil,
        unitPriceWithoutTaxDisplay: String? = nil,
        unitListPriceWithoutTax: Double? = nil,
        unitListPriceWithoutTaxDisplay: String? = nil,
        grossModeOption: Nullable<String>? = nil,
        taxMode: String? = nil,
        priceDetail: ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetail? = nil,
        quantityBehavior: String? = nil,
        quantityDefault: Int? = nil,
        discountDuration: Int? = nil,
        cancellationChoice: String? = nil,
        startNewTerm: Bool? = nil,
        subscriptionCancelDisabled: Bool? = nil,
        notifications: [ListAllQuotesResponseEmbeddedQuotesItemItemsItemNotificationsItem]? = nil,
        productDescriptions: ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptions? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.product = product
        self.attributes = attributes
        self.customPrice = customPrice
        self.display = display
        self.image = image
        self.intervalCount = intervalCount
        self.period = period
        self.periodDays = periodDays
        self.quantity = quantity
        self.renewIntoProducts = renewIntoProducts
        self.taxes = taxes
        self.trialDays = trialDays
        self.subscription = subscription
        self.unitTrialPrice = unitTrialPrice
        self.trialPriceWithoutTax = trialPriceWithoutTax
        self.trialExtendedPrice = trialExtendedPrice
        self.trialExtendedPriceWithoutTax = trialExtendedPriceWithoutTax
        self.trialUnitTax = trialUnitTax
        self.trialExtendedTax = trialExtendedTax
        self.driver = driver
        self.type = type
        self.unitCouponDiscount = unitCouponDiscount
        self.unitCouponDiscountDisplay = unitCouponDiscountDisplay
        self.unitCouponDiscountInPayoutCurrency = unitCouponDiscountInPayoutCurrency
        self.unitCouponDiscountInPayoutCurrencyDisplay = unitCouponDiscountInPayoutCurrencyDisplay
        self.unitDiscount = unitDiscount
        self.unitDiscountWithoutTax = unitDiscountWithoutTax
        self.unitDiscountDisplay = unitDiscountDisplay
        self.unitDiscountInPayoutCurrency = unitDiscountInPayoutCurrency
        self.unitDiscountInPayoutCurrencyDisplay = unitDiscountInPayoutCurrencyDisplay
        self.unitListPrice = unitListPrice
        self.unitListPriceDisplay = unitListPriceDisplay
        self.unitListPriceInPayoutCurrency = unitListPriceInPayoutCurrency
        self.unitListPriceInPayoutCurrencyDisplay = unitListPriceInPayoutCurrencyDisplay
        self.unitPrice = unitPrice
        self.unitPriceDisplay = unitPriceDisplay
        self.unitPriceInPayoutCurrency = unitPriceInPayoutCurrency
        self.unitPriceInPayoutCurrencyDisplay = unitPriceInPayoutCurrencyDisplay
        self.unitPriceWithoutTax = unitPriceWithoutTax
        self.unitPriceWithoutTaxDisplay = unitPriceWithoutTaxDisplay
        self.unitListPriceWithoutTax = unitListPriceWithoutTax
        self.unitListPriceWithoutTaxDisplay = unitListPriceWithoutTaxDisplay
        self.grossModeOption = grossModeOption
        self.taxMode = taxMode
        self.priceDetail = priceDetail
        self.quantityBehavior = quantityBehavior
        self.quantityDefault = quantityDefault
        self.discountDuration = discountDuration
        self.cancellationChoice = cancellationChoice
        self.startNewTerm = startNewTerm
        self.subscriptionCancelDisabled = subscriptionCancelDisabled
        self.notifications = notifications
        self.productDescriptions = productDescriptions
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.attributes = try container.decodeNullableIfPresent([String: Nullable<String>].self, forKey: .attributes)
        self.customPrice = try container.decodeIfPresent(Bool.self, forKey: .customPrice)
        self.display = try container.decodeIfPresent(String.self, forKey: .display)
        self.image = try container.decodeNullableIfPresent(String.self, forKey: .image)
        self.intervalCount = try container.decodeNullableIfPresent(String.self, forKey: .intervalCount)
        self.period = try container.decodeNullableIfPresent(String.self, forKey: .period)
        self.periodDays = try container.decodeNullableIfPresent(String.self, forKey: .periodDays)
        self.quantity = try container.decodeIfPresent(Int.self, forKey: .quantity)
        self.renewIntoProducts = try container.decodeIfPresent([ListAllQuotesResponseEmbeddedQuotesItemItemsItemRenewIntoProductsItem].self, forKey: .renewIntoProducts)
        self.taxes = try container.decodeIfPresent([ListAllQuotesResponseEmbeddedQuotesItemItemsItemTaxesItem].self, forKey: .taxes)
        self.trialDays = try container.decodeNullableIfPresent(Int.self, forKey: .trialDays)
        self.subscription = try container.decodeIfPresent(Bool.self, forKey: .subscription)
        self.unitTrialPrice = try container.decodeIfPresent(Double.self, forKey: .unitTrialPrice)
        self.trialPriceWithoutTax = try container.decodeNullableIfPresent(Double.self, forKey: .trialPriceWithoutTax)
        self.trialExtendedPrice = try container.decodeNullableIfPresent(Double.self, forKey: .trialExtendedPrice)
        self.trialExtendedPriceWithoutTax = try container.decodeNullableIfPresent(Double.self, forKey: .trialExtendedPriceWithoutTax)
        self.trialUnitTax = try container.decodeNullableIfPresent(Double.self, forKey: .trialUnitTax)
        self.trialExtendedTax = try container.decodeNullableIfPresent(Double.self, forKey: .trialExtendedTax)
        self.driver = try container.decodeNullableIfPresent(String.self, forKey: .driver)
        self.type = try container.decodeNullableIfPresent(String.self, forKey: .type)
        self.unitCouponDiscount = try container.decodeIfPresent(Double.self, forKey: .unitCouponDiscount)
        self.unitCouponDiscountDisplay = try container.decodeIfPresent(String.self, forKey: .unitCouponDiscountDisplay)
        self.unitCouponDiscountInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .unitCouponDiscountInPayoutCurrency)
        self.unitCouponDiscountInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .unitCouponDiscountInPayoutCurrencyDisplay)
        self.unitDiscount = try container.decodeIfPresent(Double.self, forKey: .unitDiscount)
        self.unitDiscountWithoutTax = try container.decodeIfPresent(Double.self, forKey: .unitDiscountWithoutTax)
        self.unitDiscountDisplay = try container.decodeIfPresent(String.self, forKey: .unitDiscountDisplay)
        self.unitDiscountInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .unitDiscountInPayoutCurrency)
        self.unitDiscountInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .unitDiscountInPayoutCurrencyDisplay)
        self.unitListPrice = try container.decodeIfPresent(Double.self, forKey: .unitListPrice)
        self.unitListPriceDisplay = try container.decodeIfPresent(String.self, forKey: .unitListPriceDisplay)
        self.unitListPriceInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .unitListPriceInPayoutCurrency)
        self.unitListPriceInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .unitListPriceInPayoutCurrencyDisplay)
        self.unitPrice = try container.decodeIfPresent(Double.self, forKey: .unitPrice)
        self.unitPriceDisplay = try container.decodeIfPresent(String.self, forKey: .unitPriceDisplay)
        self.unitPriceInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .unitPriceInPayoutCurrency)
        self.unitPriceInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .unitPriceInPayoutCurrencyDisplay)
        self.unitPriceWithoutTax = try container.decodeIfPresent(Double.self, forKey: .unitPriceWithoutTax)
        self.unitPriceWithoutTaxDisplay = try container.decodeIfPresent(String.self, forKey: .unitPriceWithoutTaxDisplay)
        self.unitListPriceWithoutTax = try container.decodeIfPresent(Double.self, forKey: .unitListPriceWithoutTax)
        self.unitListPriceWithoutTaxDisplay = try container.decodeIfPresent(String.self, forKey: .unitListPriceWithoutTaxDisplay)
        self.grossModeOption = try container.decodeNullableIfPresent(String.self, forKey: .grossModeOption)
        self.taxMode = try container.decodeIfPresent(String.self, forKey: .taxMode)
        self.priceDetail = try container.decodeIfPresent(ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetail.self, forKey: .priceDetail)
        self.quantityBehavior = try container.decodeIfPresent(String.self, forKey: .quantityBehavior)
        self.quantityDefault = try container.decodeIfPresent(Int.self, forKey: .quantityDefault)
        self.discountDuration = try container.decodeIfPresent(Int.self, forKey: .discountDuration)
        self.cancellationChoice = try container.decodeIfPresent(String.self, forKey: .cancellationChoice)
        self.startNewTerm = try container.decodeIfPresent(Bool.self, forKey: .startNewTerm)
        self.subscriptionCancelDisabled = try container.decodeIfPresent(Bool.self, forKey: .subscriptionCancelDisabled)
        self.notifications = try container.decodeIfPresent([ListAllQuotesResponseEmbeddedQuotesItemItemsItemNotificationsItem].self, forKey: .notifications)
        self.productDescriptions = try container.decodeIfPresent(ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptions.self, forKey: .productDescriptions)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeNullableIfPresent(self.attributes, forKey: .attributes)
        try container.encodeIfPresent(self.customPrice, forKey: .customPrice)
        try container.encodeIfPresent(self.display, forKey: .display)
        try container.encodeNullableIfPresent(self.image, forKey: .image)
        try container.encodeNullableIfPresent(self.intervalCount, forKey: .intervalCount)
        try container.encodeNullableIfPresent(self.period, forKey: .period)
        try container.encodeNullableIfPresent(self.periodDays, forKey: .periodDays)
        try container.encodeIfPresent(self.quantity, forKey: .quantity)
        try container.encodeIfPresent(self.renewIntoProducts, forKey: .renewIntoProducts)
        try container.encodeIfPresent(self.taxes, forKey: .taxes)
        try container.encodeNullableIfPresent(self.trialDays, forKey: .trialDays)
        try container.encodeIfPresent(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.unitTrialPrice, forKey: .unitTrialPrice)
        try container.encodeNullableIfPresent(self.trialPriceWithoutTax, forKey: .trialPriceWithoutTax)
        try container.encodeNullableIfPresent(self.trialExtendedPrice, forKey: .trialExtendedPrice)
        try container.encodeNullableIfPresent(self.trialExtendedPriceWithoutTax, forKey: .trialExtendedPriceWithoutTax)
        try container.encodeNullableIfPresent(self.trialUnitTax, forKey: .trialUnitTax)
        try container.encodeNullableIfPresent(self.trialExtendedTax, forKey: .trialExtendedTax)
        try container.encodeNullableIfPresent(self.driver, forKey: .driver)
        try container.encodeNullableIfPresent(self.type, forKey: .type)
        try container.encodeIfPresent(self.unitCouponDiscount, forKey: .unitCouponDiscount)
        try container.encodeIfPresent(self.unitCouponDiscountDisplay, forKey: .unitCouponDiscountDisplay)
        try container.encodeIfPresent(self.unitCouponDiscountInPayoutCurrency, forKey: .unitCouponDiscountInPayoutCurrency)
        try container.encodeIfPresent(self.unitCouponDiscountInPayoutCurrencyDisplay, forKey: .unitCouponDiscountInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.unitDiscount, forKey: .unitDiscount)
        try container.encodeIfPresent(self.unitDiscountWithoutTax, forKey: .unitDiscountWithoutTax)
        try container.encodeIfPresent(self.unitDiscountDisplay, forKey: .unitDiscountDisplay)
        try container.encodeIfPresent(self.unitDiscountInPayoutCurrency, forKey: .unitDiscountInPayoutCurrency)
        try container.encodeIfPresent(self.unitDiscountInPayoutCurrencyDisplay, forKey: .unitDiscountInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.unitListPrice, forKey: .unitListPrice)
        try container.encodeIfPresent(self.unitListPriceDisplay, forKey: .unitListPriceDisplay)
        try container.encodeIfPresent(self.unitListPriceInPayoutCurrency, forKey: .unitListPriceInPayoutCurrency)
        try container.encodeIfPresent(self.unitListPriceInPayoutCurrencyDisplay, forKey: .unitListPriceInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.unitPrice, forKey: .unitPrice)
        try container.encodeIfPresent(self.unitPriceDisplay, forKey: .unitPriceDisplay)
        try container.encodeIfPresent(self.unitPriceInPayoutCurrency, forKey: .unitPriceInPayoutCurrency)
        try container.encodeIfPresent(self.unitPriceInPayoutCurrencyDisplay, forKey: .unitPriceInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.unitPriceWithoutTax, forKey: .unitPriceWithoutTax)
        try container.encodeIfPresent(self.unitPriceWithoutTaxDisplay, forKey: .unitPriceWithoutTaxDisplay)
        try container.encodeIfPresent(self.unitListPriceWithoutTax, forKey: .unitListPriceWithoutTax)
        try container.encodeIfPresent(self.unitListPriceWithoutTaxDisplay, forKey: .unitListPriceWithoutTaxDisplay)
        try container.encodeNullableIfPresent(self.grossModeOption, forKey: .grossModeOption)
        try container.encodeIfPresent(self.taxMode, forKey: .taxMode)
        try container.encodeIfPresent(self.priceDetail, forKey: .priceDetail)
        try container.encodeIfPresent(self.quantityBehavior, forKey: .quantityBehavior)
        try container.encodeIfPresent(self.quantityDefault, forKey: .quantityDefault)
        try container.encodeIfPresent(self.discountDuration, forKey: .discountDuration)
        try container.encodeIfPresent(self.cancellationChoice, forKey: .cancellationChoice)
        try container.encodeIfPresent(self.startNewTerm, forKey: .startNewTerm)
        try container.encodeIfPresent(self.subscriptionCancelDisabled, forKey: .subscriptionCancelDisabled)
        try container.encodeIfPresent(self.notifications, forKey: .notifications)
        try container.encodeIfPresent(self.productDescriptions, forKey: .productDescriptions)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case product
        case attributes
        case customPrice
        case display
        case image
        case intervalCount
        case period
        case periodDays
        case quantity
        case renewIntoProducts
        case taxes
        case trialDays
        case subscription
        case unitTrialPrice
        case trialPriceWithoutTax
        case trialExtendedPrice
        case trialExtendedPriceWithoutTax
        case trialUnitTax
        case trialExtendedTax
        case driver
        case type
        case unitCouponDiscount
        case unitCouponDiscountDisplay
        case unitCouponDiscountInPayoutCurrency
        case unitCouponDiscountInPayoutCurrencyDisplay
        case unitDiscount
        case unitDiscountWithoutTax
        case unitDiscountDisplay
        case unitDiscountInPayoutCurrency
        case unitDiscountInPayoutCurrencyDisplay
        case unitListPrice
        case unitListPriceDisplay
        case unitListPriceInPayoutCurrency
        case unitListPriceInPayoutCurrencyDisplay
        case unitPrice
        case unitPriceDisplay
        case unitPriceInPayoutCurrency
        case unitPriceInPayoutCurrencyDisplay
        case unitPriceWithoutTax
        case unitPriceWithoutTaxDisplay
        case unitListPriceWithoutTax
        case unitListPriceWithoutTaxDisplay
        case grossModeOption
        case taxMode
        case priceDetail
        case quantityBehavior
        case quantityDefault
        case discountDuration
        case cancellationChoice
        case startNewTerm
        case subscriptionCancelDisabled
        case notifications
        case productDescriptions
    }
}