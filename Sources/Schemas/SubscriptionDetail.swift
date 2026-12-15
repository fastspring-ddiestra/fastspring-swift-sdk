import Foundation

/// Detailed information about a subscription in a group.
public struct SubscriptionDetail: Codable, Hashable, Sendable {
    /// The subscription ID.
    public let subscription: String?
    /// The product path associated with the subscription.
    public let baseSubscriptionProduct: String?
    /// The display name of the product.
    public let baseSubscriptionProductDisplay: String?
    /// Timestamp of the current period start.
    public let periodStartDate: Int64?
    /// Human-readable display of the start date.
    public let periodStartDateDisplay: String?
    /// ISO8601 formatted start date.
    public let periodStartDateDisplayIso8601: String?
    /// Timestamp of the next billing date.
    public let nextPeriodDate: Int64?
    /// Human-readable display of the next billing date.
    public let nextPeriodDateDisplay: String?
    /// ISO8601 formatted next billing date.
    public let nextPeriodDateDisplayIso8601: String?
    /// Current status of the subscription relative to co-terming.
    public let coTermStatus: String?
    /// The formatted renewal amount.
    public let renewalAmount: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscription: String? = nil,
        baseSubscriptionProduct: String? = nil,
        baseSubscriptionProductDisplay: String? = nil,
        periodStartDate: Int64? = nil,
        periodStartDateDisplay: String? = nil,
        periodStartDateDisplayIso8601: String? = nil,
        nextPeriodDate: Int64? = nil,
        nextPeriodDateDisplay: String? = nil,
        nextPeriodDateDisplayIso8601: String? = nil,
        coTermStatus: String? = nil,
        renewalAmount: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subscription = subscription
        self.baseSubscriptionProduct = baseSubscriptionProduct
        self.baseSubscriptionProductDisplay = baseSubscriptionProductDisplay
        self.periodStartDate = periodStartDate
        self.periodStartDateDisplay = periodStartDateDisplay
        self.periodStartDateDisplayIso8601 = periodStartDateDisplayIso8601
        self.nextPeriodDate = nextPeriodDate
        self.nextPeriodDateDisplay = nextPeriodDateDisplay
        self.nextPeriodDateDisplayIso8601 = nextPeriodDateDisplayIso8601
        self.coTermStatus = coTermStatus
        self.renewalAmount = renewalAmount
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subscription = try container.decodeIfPresent(String.self, forKey: .subscription)
        self.baseSubscriptionProduct = try container.decodeIfPresent(String.self, forKey: .baseSubscriptionProduct)
        self.baseSubscriptionProductDisplay = try container.decodeIfPresent(String.self, forKey: .baseSubscriptionProductDisplay)
        self.periodStartDate = try container.decodeIfPresent(Int64.self, forKey: .periodStartDate)
        self.periodStartDateDisplay = try container.decodeIfPresent(String.self, forKey: .periodStartDateDisplay)
        self.periodStartDateDisplayIso8601 = try container.decodeIfPresent(String.self, forKey: .periodStartDateDisplayIso8601)
        self.nextPeriodDate = try container.decodeIfPresent(Int64.self, forKey: .nextPeriodDate)
        self.nextPeriodDateDisplay = try container.decodeIfPresent(String.self, forKey: .nextPeriodDateDisplay)
        self.nextPeriodDateDisplayIso8601 = try container.decodeIfPresent(String.self, forKey: .nextPeriodDateDisplayIso8601)
        self.coTermStatus = try container.decodeIfPresent(String.self, forKey: .coTermStatus)
        self.renewalAmount = try container.decodeIfPresent(String.self, forKey: .renewalAmount)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.baseSubscriptionProduct, forKey: .baseSubscriptionProduct)
        try container.encodeIfPresent(self.baseSubscriptionProductDisplay, forKey: .baseSubscriptionProductDisplay)
        try container.encodeIfPresent(self.periodStartDate, forKey: .periodStartDate)
        try container.encodeIfPresent(self.periodStartDateDisplay, forKey: .periodStartDateDisplay)
        try container.encodeIfPresent(self.periodStartDateDisplayIso8601, forKey: .periodStartDateDisplayIso8601)
        try container.encodeIfPresent(self.nextPeriodDate, forKey: .nextPeriodDate)
        try container.encodeIfPresent(self.nextPeriodDateDisplay, forKey: .nextPeriodDateDisplay)
        try container.encodeIfPresent(self.nextPeriodDateDisplayIso8601, forKey: .nextPeriodDateDisplayIso8601)
        try container.encodeIfPresent(self.coTermStatus, forKey: .coTermStatus)
        try container.encodeIfPresent(self.renewalAmount, forKey: .renewalAmount)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case subscription
        case baseSubscriptionProduct
        case baseSubscriptionProductDisplay
        case periodStartDate
        case periodStartDateDisplay
        case periodStartDateDisplayIso8601 = "periodStartDateDisplayISO8601"
        case nextPeriodDate
        case nextPeriodDateDisplay
        case nextPeriodDateDisplayIso8601 = "nextPeriodDateDisplayISO8601"
        case coTermStatus
        case renewalAmount
    }
}