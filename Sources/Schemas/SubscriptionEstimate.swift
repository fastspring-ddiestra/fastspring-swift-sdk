import Foundation

/// Estimation details for a single subscription.
public struct SubscriptionEstimate: Codable, Hashable, Sendable {
    /// The subscription ID.
    public let subscription: String?
    /// Currency code.
    public let currency: String?
    /// Timezone code.
    public let timezone: String?
    /// Timestamp of the period start.
    public let periodStartDate: Int64?
    /// Display string for period start.
    public let periodStartDateDisplay: String?
    /// ISO8601 string for period start.
    public let periodStartDateDisplayIso8601: String?
    /// Timestamp of the period end.
    public let periodEndDate: Int64?
    /// Display string for period end.
    public let periodEndDateDisplay: String?
    /// ISO8601 string for period end.
    public let periodEndDateDisplayIso8601: String?
    /// Number of periods remaining.
    public let remainingPeriods: Int?
    /// Timestamp of the next charge.
    public let nextChargeDate: Int64?
    /// Display string for next charge.
    public let nextChargeDateDisplay: String?
    /// ISO8601 string for next charge.
    public let nextChargeDateDisplayIso8601: String?
    /// Whether the subscription supports proration.
    public let isProratable: Bool?
    /// Status of the proration calculation.
    public let prorationStatus: String?
    public let currentPlan: PlanSnapshot?
    public let proposedPlan: PlanSnapshot?
    public let amountDue: AmountDue?
    public let discountTotals: DiscountTotals?
    /// Overall status of the estimate for this subscription.
    public let status: String?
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
        remainingPeriods: Int? = nil,
        nextChargeDate: Int64? = nil,
        nextChargeDateDisplay: String? = nil,
        nextChargeDateDisplayIso8601: String? = nil,
        isProratable: Bool? = nil,
        prorationStatus: String? = nil,
        currentPlan: PlanSnapshot? = nil,
        proposedPlan: PlanSnapshot? = nil,
        amountDue: AmountDue? = nil,
        discountTotals: DiscountTotals? = nil,
        status: String? = nil,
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
        self.remainingPeriods = remainingPeriods
        self.nextChargeDate = nextChargeDate
        self.nextChargeDateDisplay = nextChargeDateDisplay
        self.nextChargeDateDisplayIso8601 = nextChargeDateDisplayIso8601
        self.isProratable = isProratable
        self.prorationStatus = prorationStatus
        self.currentPlan = currentPlan
        self.proposedPlan = proposedPlan
        self.amountDue = amountDue
        self.discountTotals = discountTotals
        self.status = status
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
        self.remainingPeriods = try container.decodeIfPresent(Int.self, forKey: .remainingPeriods)
        self.nextChargeDate = try container.decodeIfPresent(Int64.self, forKey: .nextChargeDate)
        self.nextChargeDateDisplay = try container.decodeIfPresent(String.self, forKey: .nextChargeDateDisplay)
        self.nextChargeDateDisplayIso8601 = try container.decodeIfPresent(String.self, forKey: .nextChargeDateDisplayIso8601)
        self.isProratable = try container.decodeIfPresent(Bool.self, forKey: .isProratable)
        self.prorationStatus = try container.decodeIfPresent(String.self, forKey: .prorationStatus)
        self.currentPlan = try container.decodeIfPresent(PlanSnapshot.self, forKey: .currentPlan)
        self.proposedPlan = try container.decodeIfPresent(PlanSnapshot.self, forKey: .proposedPlan)
        self.amountDue = try container.decodeIfPresent(AmountDue.self, forKey: .amountDue)
        self.discountTotals = try container.decodeIfPresent(DiscountTotals.self, forKey: .discountTotals)
        self.status = try container.decodeIfPresent(String.self, forKey: .status)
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
        try container.encodeIfPresent(self.remainingPeriods, forKey: .remainingPeriods)
        try container.encodeIfPresent(self.nextChargeDate, forKey: .nextChargeDate)
        try container.encodeIfPresent(self.nextChargeDateDisplay, forKey: .nextChargeDateDisplay)
        try container.encodeIfPresent(self.nextChargeDateDisplayIso8601, forKey: .nextChargeDateDisplayIso8601)
        try container.encodeIfPresent(self.isProratable, forKey: .isProratable)
        try container.encodeIfPresent(self.prorationStatus, forKey: .prorationStatus)
        try container.encodeIfPresent(self.currentPlan, forKey: .currentPlan)
        try container.encodeIfPresent(self.proposedPlan, forKey: .proposedPlan)
        try container.encodeIfPresent(self.amountDue, forKey: .amountDue)
        try container.encodeIfPresent(self.discountTotals, forKey: .discountTotals)
        try container.encodeIfPresent(self.status, forKey: .status)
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
        case remainingPeriods
        case nextChargeDate
        case nextChargeDateDisplay
        case nextChargeDateDisplayIso8601 = "nextChargeDateDisplayISO8601"
        case isProratable
        case prorationStatus
        case currentPlan
        case proposedPlan
        case amountDue
        case discountTotals
        case status
    }
}