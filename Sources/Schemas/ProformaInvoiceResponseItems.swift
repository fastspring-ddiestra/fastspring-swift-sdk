import Foundation

/// Details of the items in the proforma invoice.
public struct ProformaInvoiceResponseItems: Codable, Hashable, Sendable {
    /// Unique identifier for the subscription.
    public let subscription: String?
    /// Currency of the items.
    public let currency: String?
    /// Timezone of the items.
    public let timezone: String?
    /// Start date of the period in epoch milliseconds.
    public let periodStartDate: Int64?
    /// Human-readable format of the start date.
    public let periodStartDateDisplay: String?
    /// ISO 8601 format of the start date.
    public let periodStartDateDisplayIso8601: String?
    /// End date of the period in epoch milliseconds.
    public let periodEndDate: Int64?
    /// Human-readable format of the end date.
    public let periodEndDateDisplay: String?
    /// End date of the period in ISO 8601 format.
    public let periodEndDateDisplayIso8601: String?
    /// End date of the subscription.
    public let endDate: Nullable<String>?
    /// End date of the subscription in human-readable format.
    public let endDateDisplay: Nullable<String>?
    /// End date of the subscription in ISO 8601 format.
    public let endDateDisplayIso8601: Nullable<String>?
    /// Number of remaining periods.
    public let remainingPeriods: Int?
    /// Next charge date in epoch milliseconds.
    public let nextChargeDate: Int64?
    /// Next charge date in human-readable format.
    public let nextChargeDateDisplay: String?
    /// Next charge date in ISO 8601 format.
    public let nextChargeDateDisplayIso8601: String?
    /// Indicates if the subscription is proratable.
    public let isProratable: Bool?
    /// Proration status of the subscription.
    public let prorationStatus: String?
    /// Current plan details.
    public let currentPlan: ProformaInvoiceResponseItemsCurrentPlan?
    /// Proposed plan details.
    public let proposedPlan: ProformaInvoiceResponseItemsProposedPlan?
    /// Details of the amount due.
    public let amountDue: ProformaInvoiceResponseItemsAmountDue?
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
        endDate: Nullable<String>? = nil,
        endDateDisplay: Nullable<String>? = nil,
        endDateDisplayIso8601: Nullable<String>? = nil,
        remainingPeriods: Int? = nil,
        nextChargeDate: Int64? = nil,
        nextChargeDateDisplay: String? = nil,
        nextChargeDateDisplayIso8601: String? = nil,
        isProratable: Bool? = nil,
        prorationStatus: String? = nil,
        currentPlan: ProformaInvoiceResponseItemsCurrentPlan? = nil,
        proposedPlan: ProformaInvoiceResponseItemsProposedPlan? = nil,
        amountDue: ProformaInvoiceResponseItemsAmountDue? = nil,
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
        self.endDate = endDate
        self.endDateDisplay = endDateDisplay
        self.endDateDisplayIso8601 = endDateDisplayIso8601
        self.remainingPeriods = remainingPeriods
        self.nextChargeDate = nextChargeDate
        self.nextChargeDateDisplay = nextChargeDateDisplay
        self.nextChargeDateDisplayIso8601 = nextChargeDateDisplayIso8601
        self.isProratable = isProratable
        self.prorationStatus = prorationStatus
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
        self.endDate = try container.decodeNullableIfPresent(String.self, forKey: .endDate)
        self.endDateDisplay = try container.decodeNullableIfPresent(String.self, forKey: .endDateDisplay)
        self.endDateDisplayIso8601 = try container.decodeNullableIfPresent(String.self, forKey: .endDateDisplayIso8601)
        self.remainingPeriods = try container.decodeIfPresent(Int.self, forKey: .remainingPeriods)
        self.nextChargeDate = try container.decodeIfPresent(Int64.self, forKey: .nextChargeDate)
        self.nextChargeDateDisplay = try container.decodeIfPresent(String.self, forKey: .nextChargeDateDisplay)
        self.nextChargeDateDisplayIso8601 = try container.decodeIfPresent(String.self, forKey: .nextChargeDateDisplayIso8601)
        self.isProratable = try container.decodeIfPresent(Bool.self, forKey: .isProratable)
        self.prorationStatus = try container.decodeIfPresent(String.self, forKey: .prorationStatus)
        self.currentPlan = try container.decodeIfPresent(ProformaInvoiceResponseItemsCurrentPlan.self, forKey: .currentPlan)
        self.proposedPlan = try container.decodeIfPresent(ProformaInvoiceResponseItemsProposedPlan.self, forKey: .proposedPlan)
        self.amountDue = try container.decodeIfPresent(ProformaInvoiceResponseItemsAmountDue.self, forKey: .amountDue)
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
        try container.encodeNullableIfPresent(self.endDate, forKey: .endDate)
        try container.encodeNullableIfPresent(self.endDateDisplay, forKey: .endDateDisplay)
        try container.encodeNullableIfPresent(self.endDateDisplayIso8601, forKey: .endDateDisplayIso8601)
        try container.encodeIfPresent(self.remainingPeriods, forKey: .remainingPeriods)
        try container.encodeIfPresent(self.nextChargeDate, forKey: .nextChargeDate)
        try container.encodeIfPresent(self.nextChargeDateDisplay, forKey: .nextChargeDateDisplay)
        try container.encodeIfPresent(self.nextChargeDateDisplayIso8601, forKey: .nextChargeDateDisplayIso8601)
        try container.encodeIfPresent(self.isProratable, forKey: .isProratable)
        try container.encodeIfPresent(self.prorationStatus, forKey: .prorationStatus)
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
        case endDate
        case endDateDisplay
        case endDateDisplayIso8601 = "endDateDisplayISO8601"
        case remainingPeriods
        case nextChargeDate
        case nextChargeDateDisplay
        case nextChargeDateDisplayIso8601 = "nextChargeDateDisplayISO8601"
        case isProratable
        case prorationStatus
        case currentPlan
        case proposedPlan
        case amountDue
    }
}