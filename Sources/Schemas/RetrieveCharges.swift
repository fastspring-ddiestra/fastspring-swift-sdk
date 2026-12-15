import Foundation

public struct RetrieveCharges: Codable, Hashable, Sendable {
    /// Three-letter currency code (<a href="https://en.wikipedia.org/wiki/ISO_4217">ISO 4217</a>).
    public let currency: String?
    /// Total after discounts and taxes.
    public let total: Double?
    /// Three-letter currency code (<a href="https://en.wikipedia.org/wiki/ISO_4217">ISO 4217</a>).
    public let payoutCurrency: String?
    /// Total after discounts and taxes.
    public let totalInPayoutCurrency: Double?
    /// The status of the charge.
    public let status: RetrieveChargesStatus?
    /// The order ID associated with this charge.
    public let order: String?
    /// The order reference associated with this charge.
    public let orderReference: String?
    /// The subscription ID associated with this charge.
    public let subscription: Nullable<String>?
    /// The timestamp when this charge happened (Unix).
    public let timestamp: Int64?
    /// The timestamp when this charge happened (Unix).
    public let timestampValue: Int64?
    /// The timestamp when this charge happened (Unix seconds).
    public let timestampInSeconds: Int64?
    /// The timestamp when this charge happened (MM/DD/YY).
    public let timestampDisplay: String?
    /// The timestamp when this charge happened (<a href="https://www.iso.org/iso-8601-date-and-time-format.html">ISO 8601</a>).
    public let timestampDisplayIso8601: CalendarDate?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        currency: String? = nil,
        total: Double? = nil,
        payoutCurrency: String? = nil,
        totalInPayoutCurrency: Double? = nil,
        status: RetrieveChargesStatus? = nil,
        order: String? = nil,
        orderReference: String? = nil,
        subscription: Nullable<String>? = nil,
        timestamp: Int64? = nil,
        timestampValue: Int64? = nil,
        timestampInSeconds: Int64? = nil,
        timestampDisplay: String? = nil,
        timestampDisplayIso8601: CalendarDate? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.currency = currency
        self.total = total
        self.payoutCurrency = payoutCurrency
        self.totalInPayoutCurrency = totalInPayoutCurrency
        self.status = status
        self.order = order
        self.orderReference = orderReference
        self.subscription = subscription
        self.timestamp = timestamp
        self.timestampValue = timestampValue
        self.timestampInSeconds = timestampInSeconds
        self.timestampDisplay = timestampDisplay
        self.timestampDisplayIso8601 = timestampDisplayIso8601
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.currency = try container.decodeIfPresent(String.self, forKey: .currency)
        self.total = try container.decodeIfPresent(Double.self, forKey: .total)
        self.payoutCurrency = try container.decodeIfPresent(String.self, forKey: .payoutCurrency)
        self.totalInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .totalInPayoutCurrency)
        self.status = try container.decodeIfPresent(RetrieveChargesStatus.self, forKey: .status)
        self.order = try container.decodeIfPresent(String.self, forKey: .order)
        self.orderReference = try container.decodeIfPresent(String.self, forKey: .orderReference)
        self.subscription = try container.decodeNullableIfPresent(String.self, forKey: .subscription)
        self.timestamp = try container.decodeIfPresent(Int64.self, forKey: .timestamp)
        self.timestampValue = try container.decodeIfPresent(Int64.self, forKey: .timestampValue)
        self.timestampInSeconds = try container.decodeIfPresent(Int64.self, forKey: .timestampInSeconds)
        self.timestampDisplay = try container.decodeIfPresent(String.self, forKey: .timestampDisplay)
        self.timestampDisplayIso8601 = try container.decodeIfPresent(CalendarDate.self, forKey: .timestampDisplayIso8601)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.currency, forKey: .currency)
        try container.encodeIfPresent(self.total, forKey: .total)
        try container.encodeIfPresent(self.payoutCurrency, forKey: .payoutCurrency)
        try container.encodeIfPresent(self.totalInPayoutCurrency, forKey: .totalInPayoutCurrency)
        try container.encodeIfPresent(self.status, forKey: .status)
        try container.encodeIfPresent(self.order, forKey: .order)
        try container.encodeIfPresent(self.orderReference, forKey: .orderReference)
        try container.encodeNullableIfPresent(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.timestamp, forKey: .timestamp)
        try container.encodeIfPresent(self.timestampValue, forKey: .timestampValue)
        try container.encodeIfPresent(self.timestampInSeconds, forKey: .timestampInSeconds)
        try container.encodeIfPresent(self.timestampDisplay, forKey: .timestampDisplay)
        try container.encodeIfPresent(self.timestampDisplayIso8601, forKey: .timestampDisplayIso8601)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case currency
        case total
        case payoutCurrency
        case totalInPayoutCurrency
        case status
        case order
        case orderReference
        case subscription
        case timestamp
        case timestampValue
        case timestampInSeconds
        case timestampDisplay
        case timestampDisplayIso8601 = "timestampDisplayISO8601"
    }
}