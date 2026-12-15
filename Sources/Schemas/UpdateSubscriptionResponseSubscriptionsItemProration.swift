import Foundation

/// Details of proration calculations, if applicable.
public struct UpdateSubscriptionResponseSubscriptionsItemProration: Codable, Hashable, Sendable {
    /// The product path for the subscription item.
    public let productPath: String?
    /// The currency used for the proration calculations.
    public let currency: String?
    /// The start date of the next billing period.
    public let nextPeriodStartDate: Date?
    /// The end date of the next billing period.
    public let nextPeriodEndDate: Date?
    /// The remaining days in the previous billing period before the change.
    public let previousRemainingDays: Double?
    /// The days elapsed in the current billing period.
    public let periodPastDays: Double?
    /// The remaining days in the new billing period after the change.
    public let nextRemainingDays: Double?
    /// Details about the regular billing period.
    public let regularPeriod: UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod?
    /// Pricing details for the next billing period.
    public let nextPricePerPeriod: UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod?
    /// Pricing details for the previous billing period.
    public let previousPricePerPeriod: UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod?
    /// The prorated amount for the used portion of the subscription.
    public let utilizedAmount: Double?
    /// The credit amount applied for unused portions.
    public let creditAmount: Double?
    /// The prorated price for the new item.
    public let proratedAmount: Double?
    /// The charge applied after proration.
    public let chargeAmount: Double?
    /// The prorated price for the unused portion of the subscription.
    public let prorateAdjustment: Double?
    /// The refunded amount for unused portions.
    public let refundAmount: Double?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        productPath: String? = nil,
        currency: String? = nil,
        nextPeriodStartDate: Date? = nil,
        nextPeriodEndDate: Date? = nil,
        previousRemainingDays: Double? = nil,
        periodPastDays: Double? = nil,
        nextRemainingDays: Double? = nil,
        regularPeriod: UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod? = nil,
        nextPricePerPeriod: UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod? = nil,
        previousPricePerPeriod: UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod? = nil,
        utilizedAmount: Double? = nil,
        creditAmount: Double? = nil,
        proratedAmount: Double? = nil,
        chargeAmount: Double? = nil,
        prorateAdjustment: Double? = nil,
        refundAmount: Double? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.productPath = productPath
        self.currency = currency
        self.nextPeriodStartDate = nextPeriodStartDate
        self.nextPeriodEndDate = nextPeriodEndDate
        self.previousRemainingDays = previousRemainingDays
        self.periodPastDays = periodPastDays
        self.nextRemainingDays = nextRemainingDays
        self.regularPeriod = regularPeriod
        self.nextPricePerPeriod = nextPricePerPeriod
        self.previousPricePerPeriod = previousPricePerPeriod
        self.utilizedAmount = utilizedAmount
        self.creditAmount = creditAmount
        self.proratedAmount = proratedAmount
        self.chargeAmount = chargeAmount
        self.prorateAdjustment = prorateAdjustment
        self.refundAmount = refundAmount
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.productPath = try container.decodeIfPresent(String.self, forKey: .productPath)
        self.currency = try container.decodeIfPresent(String.self, forKey: .currency)
        self.nextPeriodStartDate = try container.decodeIfPresent(Date.self, forKey: .nextPeriodStartDate)
        self.nextPeriodEndDate = try container.decodeIfPresent(Date.self, forKey: .nextPeriodEndDate)
        self.previousRemainingDays = try container.decodeIfPresent(Double.self, forKey: .previousRemainingDays)
        self.periodPastDays = try container.decodeIfPresent(Double.self, forKey: .periodPastDays)
        self.nextRemainingDays = try container.decodeIfPresent(Double.self, forKey: .nextRemainingDays)
        self.regularPeriod = try container.decodeIfPresent(UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod.self, forKey: .regularPeriod)
        self.nextPricePerPeriod = try container.decodeIfPresent(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod.self, forKey: .nextPricePerPeriod)
        self.previousPricePerPeriod = try container.decodeIfPresent(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod.self, forKey: .previousPricePerPeriod)
        self.utilizedAmount = try container.decodeIfPresent(Double.self, forKey: .utilizedAmount)
        self.creditAmount = try container.decodeIfPresent(Double.self, forKey: .creditAmount)
        self.proratedAmount = try container.decodeIfPresent(Double.self, forKey: .proratedAmount)
        self.chargeAmount = try container.decodeIfPresent(Double.self, forKey: .chargeAmount)
        self.prorateAdjustment = try container.decodeIfPresent(Double.self, forKey: .prorateAdjustment)
        self.refundAmount = try container.decodeIfPresent(Double.self, forKey: .refundAmount)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.productPath, forKey: .productPath)
        try container.encodeIfPresent(self.currency, forKey: .currency)
        try container.encodeIfPresent(self.nextPeriodStartDate, forKey: .nextPeriodStartDate)
        try container.encodeIfPresent(self.nextPeriodEndDate, forKey: .nextPeriodEndDate)
        try container.encodeIfPresent(self.previousRemainingDays, forKey: .previousRemainingDays)
        try container.encodeIfPresent(self.periodPastDays, forKey: .periodPastDays)
        try container.encodeIfPresent(self.nextRemainingDays, forKey: .nextRemainingDays)
        try container.encodeIfPresent(self.regularPeriod, forKey: .regularPeriod)
        try container.encodeIfPresent(self.nextPricePerPeriod, forKey: .nextPricePerPeriod)
        try container.encodeIfPresent(self.previousPricePerPeriod, forKey: .previousPricePerPeriod)
        try container.encodeIfPresent(self.utilizedAmount, forKey: .utilizedAmount)
        try container.encodeIfPresent(self.creditAmount, forKey: .creditAmount)
        try container.encodeIfPresent(self.proratedAmount, forKey: .proratedAmount)
        try container.encodeIfPresent(self.chargeAmount, forKey: .chargeAmount)
        try container.encodeIfPresent(self.prorateAdjustment, forKey: .prorateAdjustment)
        try container.encodeIfPresent(self.refundAmount, forKey: .refundAmount)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case productPath
        case currency
        case nextPeriodStartDate
        case nextPeriodEndDate
        case previousRemainingDays
        case periodPastDays
        case nextRemainingDays
        case regularPeriod
        case nextPricePerPeriod
        case previousPricePerPeriod
        case utilizedAmount
        case creditAmount
        case proratedAmount
        case chargeAmount
        case prorateAdjustment
        case refundAmount
    }
}