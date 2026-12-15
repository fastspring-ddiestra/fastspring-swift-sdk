import Foundation

/// Pricing details for the product.
public struct GetProductsByPthProductsItemPricing: Codable, Hashable, Sendable {
    /// The trial period for the product, in days. Only needed if you are creating a subscription.
    public let trial: Int?
    /// The billing interval for the product.
    public let interval: GetProductsByPthProductsItemPricingInterval?
    /// Length of the billing interval.
    public let intervalLength: Int?
    /// The number of subscription rebill periods.
    public let intervalCount: Int?
    /// Defines the behavior for the quantity of the product, such as whether it's allowed to be purchased in different quantities.
    public let quantityBehavior: GetProductsByPthProductsItemPricingQuantityBehavior?
    /// The default quantity of the product, such as 1 if no other quantity is specified.
    public let quantityDefault: Int?
    /// The price for the product in different currencies.
    public let price: GetProductsByPthProductsItemPricingPrice?
    /// Defines the discount applied when a minimum order quantity is reached, either as a percentage off or a fixed amount off.
    ///
    /// | Input Format                                 | Description                                                                                                                                | Example                             |
    /// |----------------------------------------------|--------------------------------------------------------------------------------------------------------------------------------------------|-------------------------------------|
    /// | `<quantity>: <discount>`                     | Percentage discount. If `<quantity>` units are purchased, a `<discount>`% discount is applied.                                             | `10: 25`                            |
    /// | `<quantity>: {<currency>: <amount>, ...}`    | Fixed amount discount. If `<quantity>` units are purchased, the discount is a fixed `<amount>` off in the specified currency.               | `10: {USD: 25.00, EUR: 15}`          |
    ///
    /// **Note:** Mixed discount types (combining percentage and fixed amounts for the same quantity) are not supported.
    public let quantityDiscounts: [String: GetProductsByPthProductsItemPricingQuantityDiscountsValue]?
    /// Whether date limits for the product pricing are enabled.
    public let dateLimitsEnabled: Bool?
    /// One-time setup fee details.
    public let setupFee: GetProductsByPthProductsItemPricingSetupFee?
    /// Reminder notification settings.
    public let reminderNotification: GetProductsByPthProductsItemPricingReminderNotification?
    /// Overdue notification settings.
    public let overdueNotification: GetProductsByPthProductsItemPricingOverdueNotification?
    /// Cancellation details for the product pricing.
    public let cancellation: GetProductsByPthProductsItemPricingCancellation?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        trial: Int? = nil,
        interval: GetProductsByPthProductsItemPricingInterval? = nil,
        intervalLength: Int? = nil,
        intervalCount: Int? = nil,
        quantityBehavior: GetProductsByPthProductsItemPricingQuantityBehavior? = nil,
        quantityDefault: Int? = nil,
        price: GetProductsByPthProductsItemPricingPrice? = nil,
        quantityDiscounts: [String: GetProductsByPthProductsItemPricingQuantityDiscountsValue]? = nil,
        dateLimitsEnabled: Bool? = nil,
        setupFee: GetProductsByPthProductsItemPricingSetupFee? = nil,
        reminderNotification: GetProductsByPthProductsItemPricingReminderNotification? = nil,
        overdueNotification: GetProductsByPthProductsItemPricingOverdueNotification? = nil,
        cancellation: GetProductsByPthProductsItemPricingCancellation? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.trial = trial
        self.interval = interval
        self.intervalLength = intervalLength
        self.intervalCount = intervalCount
        self.quantityBehavior = quantityBehavior
        self.quantityDefault = quantityDefault
        self.price = price
        self.quantityDiscounts = quantityDiscounts
        self.dateLimitsEnabled = dateLimitsEnabled
        self.setupFee = setupFee
        self.reminderNotification = reminderNotification
        self.overdueNotification = overdueNotification
        self.cancellation = cancellation
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.trial = try container.decodeIfPresent(Int.self, forKey: .trial)
        self.interval = try container.decodeIfPresent(GetProductsByPthProductsItemPricingInterval.self, forKey: .interval)
        self.intervalLength = try container.decodeIfPresent(Int.self, forKey: .intervalLength)
        self.intervalCount = try container.decodeIfPresent(Int.self, forKey: .intervalCount)
        self.quantityBehavior = try container.decodeIfPresent(GetProductsByPthProductsItemPricingQuantityBehavior.self, forKey: .quantityBehavior)
        self.quantityDefault = try container.decodeIfPresent(Int.self, forKey: .quantityDefault)
        self.price = try container.decodeIfPresent(GetProductsByPthProductsItemPricingPrice.self, forKey: .price)
        self.quantityDiscounts = try container.decodeIfPresent([String: GetProductsByPthProductsItemPricingQuantityDiscountsValue].self, forKey: .quantityDiscounts)
        self.dateLimitsEnabled = try container.decodeIfPresent(Bool.self, forKey: .dateLimitsEnabled)
        self.setupFee = try container.decodeIfPresent(GetProductsByPthProductsItemPricingSetupFee.self, forKey: .setupFee)
        self.reminderNotification = try container.decodeIfPresent(GetProductsByPthProductsItemPricingReminderNotification.self, forKey: .reminderNotification)
        self.overdueNotification = try container.decodeIfPresent(GetProductsByPthProductsItemPricingOverdueNotification.self, forKey: .overdueNotification)
        self.cancellation = try container.decodeIfPresent(GetProductsByPthProductsItemPricingCancellation.self, forKey: .cancellation)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.trial, forKey: .trial)
        try container.encodeIfPresent(self.interval, forKey: .interval)
        try container.encodeIfPresent(self.intervalLength, forKey: .intervalLength)
        try container.encodeIfPresent(self.intervalCount, forKey: .intervalCount)
        try container.encodeIfPresent(self.quantityBehavior, forKey: .quantityBehavior)
        try container.encodeIfPresent(self.quantityDefault, forKey: .quantityDefault)
        try container.encodeIfPresent(self.price, forKey: .price)
        try container.encodeIfPresent(self.quantityDiscounts, forKey: .quantityDiscounts)
        try container.encodeIfPresent(self.dateLimitsEnabled, forKey: .dateLimitsEnabled)
        try container.encodeIfPresent(self.setupFee, forKey: .setupFee)
        try container.encodeIfPresent(self.reminderNotification, forKey: .reminderNotification)
        try container.encodeIfPresent(self.overdueNotification, forKey: .overdueNotification)
        try container.encodeIfPresent(self.cancellation, forKey: .cancellation)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case trial
        case interval
        case intervalLength
        case intervalCount
        case quantityBehavior
        case quantityDefault
        case price
        case quantityDiscounts
        case dateLimitsEnabled
        case setupFee
        case reminderNotification
        case overdueNotification
        case cancellation
    }
}