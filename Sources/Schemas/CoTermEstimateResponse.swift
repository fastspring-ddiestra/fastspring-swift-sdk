import Foundation

/// Response containing pricing and proration estimates.
public struct CoTermEstimateResponse: Codable, Hashable, Sendable {
    /// The action performed.
    public let action: String?
    /// The result of the operation.
    public let result: String?
    /// Unique identifier for the co-term group.
    public let coTermGroupId: String?
    /// Account ID associated with the group.
    public let account: String?
    /// The currency code for the estimate.
    public let currency: String?
    /// The timezone used for the estimate dates.
    public let utc: String?
    /// Timestamp of the estimated period start.
    public let periodStartDate: Int64?
    /// Human-readable display of the period start date.
    public let periodStartDateDisplay: String?
    /// ISO8601 formatted string of the period start date.
    public let periodStartDateDisplayIso8601: String?
    /// Timestamp of the estimated period end.
    public let periodEndDate: Int64?
    /// Human-readable display of the period end date.
    public let periodEndDateDisplay: String?
    /// ISO8601 formatted string of the period end date.
    public let periodEndDateDisplayIso8601: String?
    /// Detailed breakdown of the estimate per subscription.
    public let subscriptions: [SubscriptionEstimate]?
    public let amountDueTotal: AmountDue?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String? = nil,
        result: String? = nil,
        coTermGroupId: String? = nil,
        account: String? = nil,
        currency: String? = nil,
        utc: String? = nil,
        periodStartDate: Int64? = nil,
        periodStartDateDisplay: String? = nil,
        periodStartDateDisplayIso8601: String? = nil,
        periodEndDate: Int64? = nil,
        periodEndDateDisplay: String? = nil,
        periodEndDateDisplayIso8601: String? = nil,
        subscriptions: [SubscriptionEstimate]? = nil,
        amountDueTotal: AmountDue? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.result = result
        self.coTermGroupId = coTermGroupId
        self.account = account
        self.currency = currency
        self.utc = utc
        self.periodStartDate = periodStartDate
        self.periodStartDateDisplay = periodStartDateDisplay
        self.periodStartDateDisplayIso8601 = periodStartDateDisplayIso8601
        self.periodEndDate = periodEndDate
        self.periodEndDateDisplay = periodEndDateDisplay
        self.periodEndDateDisplayIso8601 = periodEndDateDisplayIso8601
        self.subscriptions = subscriptions
        self.amountDueTotal = amountDueTotal
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.coTermGroupId = try container.decodeIfPresent(String.self, forKey: .coTermGroupId)
        self.account = try container.decodeIfPresent(String.self, forKey: .account)
        self.currency = try container.decodeIfPresent(String.self, forKey: .currency)
        self.utc = try container.decodeIfPresent(String.self, forKey: .utc)
        self.periodStartDate = try container.decodeIfPresent(Int64.self, forKey: .periodStartDate)
        self.periodStartDateDisplay = try container.decodeIfPresent(String.self, forKey: .periodStartDateDisplay)
        self.periodStartDateDisplayIso8601 = try container.decodeIfPresent(String.self, forKey: .periodStartDateDisplayIso8601)
        self.periodEndDate = try container.decodeIfPresent(Int64.self, forKey: .periodEndDate)
        self.periodEndDateDisplay = try container.decodeIfPresent(String.self, forKey: .periodEndDateDisplay)
        self.periodEndDateDisplayIso8601 = try container.decodeIfPresent(String.self, forKey: .periodEndDateDisplayIso8601)
        self.subscriptions = try container.decodeIfPresent([SubscriptionEstimate].self, forKey: .subscriptions)
        self.amountDueTotal = try container.decodeIfPresent(AmountDue.self, forKey: .amountDueTotal)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.coTermGroupId, forKey: .coTermGroupId)
        try container.encodeIfPresent(self.account, forKey: .account)
        try container.encodeIfPresent(self.currency, forKey: .currency)
        try container.encodeIfPresent(self.utc, forKey: .utc)
        try container.encodeIfPresent(self.periodStartDate, forKey: .periodStartDate)
        try container.encodeIfPresent(self.periodStartDateDisplay, forKey: .periodStartDateDisplay)
        try container.encodeIfPresent(self.periodStartDateDisplayIso8601, forKey: .periodStartDateDisplayIso8601)
        try container.encodeIfPresent(self.periodEndDate, forKey: .periodEndDate)
        try container.encodeIfPresent(self.periodEndDateDisplay, forKey: .periodEndDateDisplay)
        try container.encodeIfPresent(self.periodEndDateDisplayIso8601, forKey: .periodEndDateDisplayIso8601)
        try container.encodeIfPresent(self.subscriptions, forKey: .subscriptions)
        try container.encodeIfPresent(self.amountDueTotal, forKey: .amountDueTotal)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case result
        case coTermGroupId
        case account
        case currency
        case utc = "UTC"
        case periodStartDate
        case periodStartDateDisplay
        case periodStartDateDisplayIso8601 = "periodStartDateDisplayISO8601"
        case periodEndDate
        case periodEndDateDisplay
        case periodEndDateDisplayIso8601 = "periodEndDateDisplayISO8601"
        case subscriptions
        case amountDueTotal
    }
}