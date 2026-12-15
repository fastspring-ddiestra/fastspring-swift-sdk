import Foundation

public struct EstimateSubscriptionSuccessResponse: Codable, Hashable, Sendable {
    /// Unique identifier for the subscription.
    public let subscription: String?
    /// The subscription currency.
    public let currency: String?
    /// The timezone of the subscription.
    public let timezone: String?
    /// Start date of the current billing period in epoch milliseconds.
    public let periodStartDate: Int64?
    /// Human-readable format of the start date.
    public let periodStartDateDisplay: String?
    /// ISO 8601 format of the start date.
    public let periodStartDateDisplayIso8601: String?
    /// End date of the current billing period in epoch milliseconds.
    public let periodEndDate: Int64?
    /// Human-readable format of the end date.
    public let periodEndDateDisplay: String?
    /// ISO 8601 format of the end date.
    public let periodEndDateDisplayIso8601: String?
    /// Indicates whether this subscription change is eligible for proration.
    public let isProratable: Bool?
    /// Indicates whether proration is available for this subscription change.
    /// When `Available`, the estimated charge or credit shown in this response
    /// will apply when you confirm the plan change. All other values indicate
    /// that proration cannot proceed and the reason why.
    ///
    /// Possible values:
    ///
    /// - `Available` — Proration is available.
    /// - `The subscription is inactive.` — The subscription must be active for proration to apply.
    /// - `The subscription is scheduled to be paused.` — Proration is not available while a pause is scheduled.
    /// - `The subscription is currently paused.` — Proration cannot be applied to a paused subscription.
    /// - `The subscription doesn't have a payment method on file.` — A payment method is required for proration.
    /// - `The payment method associated with the subscription can't be used for proration.` — The current payment method does not support proration.
    /// - `Subscriptions in the trial period are not eligible for proration.` — Trial subscriptions cannot be prorated.
    /// - `Subscriptions in the trial period are not eligible for proration. The subscription is scheduled to be paused.` — Combined trial and scheduled-pause condition.
    /// - `Managed subscriptions are not eligible for proration.` — Managed subscriptions use a separate billing flow.
    /// - `The subscription is either currently on, or has passed the re-bill and can't be prorated.` — The subscription is at or past its re-bill date.
    /// - `The subscription can't be prorated since there are no successful payments posted to it.` — At least one successful payment is required.
    /// - `The subscription can't be prorated as the payment is no longer refundable.` — The refund window for the current period has closed.
    public let prorationStatus: String?
    /// Subscription end date, if set. Null for indefinitely-renewing subscriptions.
    public let endDate: Nullable<String>?
    /// Human-readable format of the subscription end date.
    public let endDateDisplay: Nullable<String>?
    /// ISO 8601 format of the subscription end date.
    public let endDateDisplayIso8601: Nullable<String>?
    /// Number of remaining billing periods. Returns `-1` for indefinite renewal.
    public let remainingPeriods: Nullable<Int>?
    /// Date of the next scheduled charge in epoch milliseconds.
    public let nextChargeDate: Int64?
    /// Human-readable format of the next charge date.
    public let nextChargeDateDisplay: String?
    /// ISO 8601 format of the next charge date.
    public let nextChargeDateDisplayIso8601: String?
    /// Discount amounts broken down by type.
    public let discountTotals: EstimateSubscriptionSuccessResponseDiscountTotals?
    /// Details of the current subscription plan.
    public let currentPlan: EstimateSubscriptionSuccessResponseCurrentPlan?
    /// Details of the proposed subscription plan.
    public let proposedPlan: EstimateSubscriptionSuccessResponseProposedPlan?
    /// Details of the amount due for the proration.
    public let amountDue: EstimateSubscriptionSuccessResponseAmountDue?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscription: String? = nil,
        currency: String? = nil,
        timezone: String? = nil,
        periodStartDate: Int64? = nil,
        periodStartDateDisplay: String? = nil,
        periodStartDateDisplayIso8601: String? = nil,
        periodEndDate: Int64? = nil,
        periodEndDateDisplay: String? = nil,
        periodEndDateDisplayIso8601: String? = nil,
        isProratable: Bool? = nil,
        prorationStatus: String? = nil,
        endDate: Nullable<String>? = nil,
        endDateDisplay: Nullable<String>? = nil,
        endDateDisplayIso8601: Nullable<String>? = nil,
        remainingPeriods: Nullable<Int>? = nil,
        nextChargeDate: Int64? = nil,
        nextChargeDateDisplay: String? = nil,
        nextChargeDateDisplayIso8601: String? = nil,
        discountTotals: EstimateSubscriptionSuccessResponseDiscountTotals? = nil,
        currentPlan: EstimateSubscriptionSuccessResponseCurrentPlan? = nil,
        proposedPlan: EstimateSubscriptionSuccessResponseProposedPlan? = nil,
        amountDue: EstimateSubscriptionSuccessResponseAmountDue? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subscription = subscription
        self.currency = currency
        self.timezone = timezone
        self.periodStartDate = periodStartDate
        self.periodStartDateDisplay = periodStartDateDisplay
        self.periodStartDateDisplayIso8601 = periodStartDateDisplayIso8601
        self.periodEndDate = periodEndDate
        self.periodEndDateDisplay = periodEndDateDisplay
        self.periodEndDateDisplayIso8601 = periodEndDateDisplayIso8601
        self.isProratable = isProratable
        self.prorationStatus = prorationStatus
        self.endDate = endDate
        self.endDateDisplay = endDateDisplay
        self.endDateDisplayIso8601 = endDateDisplayIso8601
        self.remainingPeriods = remainingPeriods
        self.nextChargeDate = nextChargeDate
        self.nextChargeDateDisplay = nextChargeDateDisplay
        self.nextChargeDateDisplayIso8601 = nextChargeDateDisplayIso8601
        self.discountTotals = discountTotals
        self.currentPlan = currentPlan
        self.proposedPlan = proposedPlan
        self.amountDue = amountDue
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subscription = try container.decodeIfPresent(String.self, forKey: .subscription)
        self.currency = try container.decodeIfPresent(String.self, forKey: .currency)
        self.timezone = try container.decodeIfPresent(String.self, forKey: .timezone)
        self.periodStartDate = try container.decodeIfPresent(Int64.self, forKey: .periodStartDate)
        self.periodStartDateDisplay = try container.decodeIfPresent(String.self, forKey: .periodStartDateDisplay)
        self.periodStartDateDisplayIso8601 = try container.decodeIfPresent(String.self, forKey: .periodStartDateDisplayIso8601)
        self.periodEndDate = try container.decodeIfPresent(Int64.self, forKey: .periodEndDate)
        self.periodEndDateDisplay = try container.decodeIfPresent(String.self, forKey: .periodEndDateDisplay)
        self.periodEndDateDisplayIso8601 = try container.decodeIfPresent(String.self, forKey: .periodEndDateDisplayIso8601)
        self.isProratable = try container.decodeIfPresent(Bool.self, forKey: .isProratable)
        self.prorationStatus = try container.decodeIfPresent(String.self, forKey: .prorationStatus)
        self.endDate = try container.decodeNullableIfPresent(String.self, forKey: .endDate)
        self.endDateDisplay = try container.decodeNullableIfPresent(String.self, forKey: .endDateDisplay)
        self.endDateDisplayIso8601 = try container.decodeNullableIfPresent(String.self, forKey: .endDateDisplayIso8601)
        self.remainingPeriods = try container.decodeNullableIfPresent(Int.self, forKey: .remainingPeriods)
        self.nextChargeDate = try container.decodeIfPresent(Int64.self, forKey: .nextChargeDate)
        self.nextChargeDateDisplay = try container.decodeIfPresent(String.self, forKey: .nextChargeDateDisplay)
        self.nextChargeDateDisplayIso8601 = try container.decodeIfPresent(String.self, forKey: .nextChargeDateDisplayIso8601)
        self.discountTotals = try container.decodeIfPresent(EstimateSubscriptionSuccessResponseDiscountTotals.self, forKey: .discountTotals)
        self.currentPlan = try container.decodeIfPresent(EstimateSubscriptionSuccessResponseCurrentPlan.self, forKey: .currentPlan)
        self.proposedPlan = try container.decodeIfPresent(EstimateSubscriptionSuccessResponseProposedPlan.self, forKey: .proposedPlan)
        self.amountDue = try container.decodeIfPresent(EstimateSubscriptionSuccessResponseAmountDue.self, forKey: .amountDue)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.currency, forKey: .currency)
        try container.encodeIfPresent(self.timezone, forKey: .timezone)
        try container.encodeIfPresent(self.periodStartDate, forKey: .periodStartDate)
        try container.encodeIfPresent(self.periodStartDateDisplay, forKey: .periodStartDateDisplay)
        try container.encodeIfPresent(self.periodStartDateDisplayIso8601, forKey: .periodStartDateDisplayIso8601)
        try container.encodeIfPresent(self.periodEndDate, forKey: .periodEndDate)
        try container.encodeIfPresent(self.periodEndDateDisplay, forKey: .periodEndDateDisplay)
        try container.encodeIfPresent(self.periodEndDateDisplayIso8601, forKey: .periodEndDateDisplayIso8601)
        try container.encodeIfPresent(self.isProratable, forKey: .isProratable)
        try container.encodeIfPresent(self.prorationStatus, forKey: .prorationStatus)
        try container.encodeNullableIfPresent(self.endDate, forKey: .endDate)
        try container.encodeNullableIfPresent(self.endDateDisplay, forKey: .endDateDisplay)
        try container.encodeNullableIfPresent(self.endDateDisplayIso8601, forKey: .endDateDisplayIso8601)
        try container.encodeNullableIfPresent(self.remainingPeriods, forKey: .remainingPeriods)
        try container.encodeIfPresent(self.nextChargeDate, forKey: .nextChargeDate)
        try container.encodeIfPresent(self.nextChargeDateDisplay, forKey: .nextChargeDateDisplay)
        try container.encodeIfPresent(self.nextChargeDateDisplayIso8601, forKey: .nextChargeDateDisplayIso8601)
        try container.encodeIfPresent(self.discountTotals, forKey: .discountTotals)
        try container.encodeIfPresent(self.currentPlan, forKey: .currentPlan)
        try container.encodeIfPresent(self.proposedPlan, forKey: .proposedPlan)
        try container.encodeIfPresent(self.amountDue, forKey: .amountDue)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case subscription
        case currency
        case timezone
        case periodStartDate
        case periodStartDateDisplay
        case periodStartDateDisplayIso8601 = "periodStartDateDisplayISO8601"
        case periodEndDate
        case periodEndDateDisplay
        case periodEndDateDisplayIso8601 = "periodEndDateDisplayISO8601"
        case isProratable
        case prorationStatus
        case endDate
        case endDateDisplay
        case endDateDisplayIso8601 = "endDateDisplayISO8601"
        case remainingPeriods
        case nextChargeDate
        case nextChargeDateDisplay
        case nextChargeDateDisplayIso8601 = "nextChargeDateDisplayISO8601"
        case discountTotals
        case currentPlan
        case proposedPlan
        case amountDue
    }
}