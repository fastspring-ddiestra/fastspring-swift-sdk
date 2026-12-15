import Foundation

/// Pricing details for the product.
public struct CreateoneormorenewproductsRequestProductsItemPricing: Codable, Hashable, Sendable {
    /// The price for the product in different currencies.
    public let price: CreateoneormorenewproductsRequestProductsItemPricingPrice
    /// The trial period for the product, in days. Only needed if you are creating a subscription.
    public let trial: Int?
    /// The billing interval for the product.
    public let interval: CreateoneormorenewproductsRequestProductsItemPricingInterval?
    /// Length of the billing interval.
    public let intervalLength: Int?
    /// Defines the behavior for the quantity of the product, such as whether it's allowed to be purchased in different quantities.
    public let quantityBehavior: CreateoneormorenewproductsRequestProductsItemPricingQuantityBehavior?
    /// The default quantity for the product, such as 1 if no other quantity is specified.
    public let quantityDefault: Int?
    /// Whether the payment for the product is collected upfront. This field is optional and defaults to `true` if not specified.
    public let paymentCollected: Bool?
    /// Whether the trial is paid. This field is optional and defaults to `false` if not specified.
    public let paidTrial: Bool?
    /// The price for the trial period in different currencies. This is mandatory if `paidTrial` is true.
    public let trialPrice: CreateoneormorenewproductsRequestProductsItemPricingTrialPrice?
    /// Defines the discount applied when a minimum order quantity is reached, either as a percentage off or a fixed amount off.
    ///
    /// | Input Format                                 | Description                                                                                                                                | Example                             |
    /// |----------------------------------------------|--------------------------------------------------------------------------------------------------------------------------------------------|-------------------------------------|
    /// | `<quantity>: <discount>`                     | Percentage discount. If `<quantity>` units are purchased, a `<discount>`% discount is applied.                                             | `10: 25`                            |
    /// | `<quantity>: {<currency>: <amount>, ...}`    | Fixed amount discount. If `<quantity>` units are purchased, the discount is a fixed `<amount>` off in the specified currency.               | `10: {USD: 25.00, EUR: 15}`          |
    ///
    /// **Note:** Mixed discount types (combining percentage and fixed amounts for the same quantity) are not supported.
    public let quantityDiscounts: [String: CreateoneormorenewproductsRequestProductsItemPricingQuantityDiscountsValue]?
    /// Reason for the discount in various languages.
    public let discountReason: CreateoneormorenewproductsRequestProductsItemPricingDiscountReason?
    /// Duration (in billing intervals) for which the discount applies.
    public let discountDuration: Int?
    /// Reminder notification settings.
    public let reminderNotification: CreateoneormorenewproductsRequestProductsItemPricingReminderNotification?
    /// Overdue notification settings.
    public let overdueNotification: CreateoneormorenewproductsRequestProductsItemPricingOverdueNotification?
    /// Cancellation details for the product pricing.
    public let cancellation: CreateoneormorenewproductsRequestProductsItemPricingCancellation?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        price: CreateoneormorenewproductsRequestProductsItemPricingPrice,
        trial: Int? = nil,
        interval: CreateoneormorenewproductsRequestProductsItemPricingInterval? = nil,
        intervalLength: Int? = nil,
        quantityBehavior: CreateoneormorenewproductsRequestProductsItemPricingQuantityBehavior? = nil,
        quantityDefault: Int? = nil,
        paymentCollected: Bool? = nil,
        paidTrial: Bool? = nil,
        trialPrice: CreateoneormorenewproductsRequestProductsItemPricingTrialPrice? = nil,
        quantityDiscounts: [String: CreateoneormorenewproductsRequestProductsItemPricingQuantityDiscountsValue]? = nil,
        discountReason: CreateoneormorenewproductsRequestProductsItemPricingDiscountReason? = nil,
        discountDuration: Int? = nil,
        reminderNotification: CreateoneormorenewproductsRequestProductsItemPricingReminderNotification? = nil,
        overdueNotification: CreateoneormorenewproductsRequestProductsItemPricingOverdueNotification? = nil,
        cancellation: CreateoneormorenewproductsRequestProductsItemPricingCancellation? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.price = price
        self.trial = trial
        self.interval = interval
        self.intervalLength = intervalLength
        self.quantityBehavior = quantityBehavior
        self.quantityDefault = quantityDefault
        self.paymentCollected = paymentCollected
        self.paidTrial = paidTrial
        self.trialPrice = trialPrice
        self.quantityDiscounts = quantityDiscounts
        self.discountReason = discountReason
        self.discountDuration = discountDuration
        self.reminderNotification = reminderNotification
        self.overdueNotification = overdueNotification
        self.cancellation = cancellation
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.price = try container.decode(CreateoneormorenewproductsRequestProductsItemPricingPrice.self, forKey: .price)
        self.trial = try container.decodeIfPresent(Int.self, forKey: .trial)
        self.interval = try container.decodeIfPresent(CreateoneormorenewproductsRequestProductsItemPricingInterval.self, forKey: .interval)
        self.intervalLength = try container.decodeIfPresent(Int.self, forKey: .intervalLength)
        self.quantityBehavior = try container.decodeIfPresent(CreateoneormorenewproductsRequestProductsItemPricingQuantityBehavior.self, forKey: .quantityBehavior)
        self.quantityDefault = try container.decodeIfPresent(Int.self, forKey: .quantityDefault)
        self.paymentCollected = try container.decodeIfPresent(Bool.self, forKey: .paymentCollected)
        self.paidTrial = try container.decodeIfPresent(Bool.self, forKey: .paidTrial)
        self.trialPrice = try container.decodeIfPresent(CreateoneormorenewproductsRequestProductsItemPricingTrialPrice.self, forKey: .trialPrice)
        self.quantityDiscounts = try container.decodeIfPresent([String: CreateoneormorenewproductsRequestProductsItemPricingQuantityDiscountsValue].self, forKey: .quantityDiscounts)
        self.discountReason = try container.decodeIfPresent(CreateoneormorenewproductsRequestProductsItemPricingDiscountReason.self, forKey: .discountReason)
        self.discountDuration = try container.decodeIfPresent(Int.self, forKey: .discountDuration)
        self.reminderNotification = try container.decodeIfPresent(CreateoneormorenewproductsRequestProductsItemPricingReminderNotification.self, forKey: .reminderNotification)
        self.overdueNotification = try container.decodeIfPresent(CreateoneormorenewproductsRequestProductsItemPricingOverdueNotification.self, forKey: .overdueNotification)
        self.cancellation = try container.decodeIfPresent(CreateoneormorenewproductsRequestProductsItemPricingCancellation.self, forKey: .cancellation)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.price, forKey: .price)
        try container.encodeIfPresent(self.trial, forKey: .trial)
        try container.encodeIfPresent(self.interval, forKey: .interval)
        try container.encodeIfPresent(self.intervalLength, forKey: .intervalLength)
        try container.encodeIfPresent(self.quantityBehavior, forKey: .quantityBehavior)
        try container.encodeIfPresent(self.quantityDefault, forKey: .quantityDefault)
        try container.encodeIfPresent(self.paymentCollected, forKey: .paymentCollected)
        try container.encodeIfPresent(self.paidTrial, forKey: .paidTrial)
        try container.encodeIfPresent(self.trialPrice, forKey: .trialPrice)
        try container.encodeIfPresent(self.quantityDiscounts, forKey: .quantityDiscounts)
        try container.encodeIfPresent(self.discountReason, forKey: .discountReason)
        try container.encodeIfPresent(self.discountDuration, forKey: .discountDuration)
        try container.encodeIfPresent(self.reminderNotification, forKey: .reminderNotification)
        try container.encodeIfPresent(self.overdueNotification, forKey: .overdueNotification)
        try container.encodeIfPresent(self.cancellation, forKey: .cancellation)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case price
        case trial
        case interval
        case intervalLength
        case quantityBehavior
        case quantityDefault
        case paymentCollected
        case paidTrial
        case trialPrice
        case quantityDiscounts
        case discountReason
        case discountDuration
        case reminderNotification
        case overdueNotification
        case cancellation
    }
}