import Foundation

public struct ListAllQuotesResponseEmbeddedQuotesItemItemsItemNotificationsItem: Codable, Hashable, Sendable {
    /// Type of notification (e.g., PAYMENT_REMINDER).
    public let notificationType: String?
    /// Indicates if the notification is enabled.
    public let enabled: Bool?
    /// Interval definitions for sending notifications.
    public let intervals: [ListAllQuotesResponseEmbeddedQuotesItemItemsItemNotificationsItemIntervalsItem]?
    /// Unit for the first notification interval.
    public let firstIntervalUnit: String?
    /// Length of the first interval.
    public let firstIntervalLength: Int?
    /// How many times the first interval repeats.
    public let firstIntervalCount: Nullable<Int>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        notificationType: String? = nil,
        enabled: Bool? = nil,
        intervals: [ListAllQuotesResponseEmbeddedQuotesItemItemsItemNotificationsItemIntervalsItem]? = nil,
        firstIntervalUnit: String? = nil,
        firstIntervalLength: Int? = nil,
        firstIntervalCount: Nullable<Int>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.notificationType = notificationType
        self.enabled = enabled
        self.intervals = intervals
        self.firstIntervalUnit = firstIntervalUnit
        self.firstIntervalLength = firstIntervalLength
        self.firstIntervalCount = firstIntervalCount
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.notificationType = try container.decodeIfPresent(String.self, forKey: .notificationType)
        self.enabled = try container.decodeIfPresent(Bool.self, forKey: .enabled)
        self.intervals = try container.decodeIfPresent([ListAllQuotesResponseEmbeddedQuotesItemItemsItemNotificationsItemIntervalsItem].self, forKey: .intervals)
        self.firstIntervalUnit = try container.decodeIfPresent(String.self, forKey: .firstIntervalUnit)
        self.firstIntervalLength = try container.decodeIfPresent(Int.self, forKey: .firstIntervalLength)
        self.firstIntervalCount = try container.decodeNullableIfPresent(Int.self, forKey: .firstIntervalCount)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.notificationType, forKey: .notificationType)
        try container.encodeIfPresent(self.enabled, forKey: .enabled)
        try container.encodeIfPresent(self.intervals, forKey: .intervals)
        try container.encodeIfPresent(self.firstIntervalUnit, forKey: .firstIntervalUnit)
        try container.encodeIfPresent(self.firstIntervalLength, forKey: .firstIntervalLength)
        try container.encodeNullableIfPresent(self.firstIntervalCount, forKey: .firstIntervalCount)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case notificationType
        case enabled
        case intervals
        case firstIntervalUnit
        case firstIntervalLength
        case firstIntervalCount
    }
}