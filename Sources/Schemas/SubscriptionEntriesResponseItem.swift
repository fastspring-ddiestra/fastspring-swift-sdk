import Foundation

public struct SubscriptionEntriesResponseItem: Codable, Hashable, Sendable {
    /// Unique identifier for the subscription order.
    public let id: String?
    /// Date when the subscription entry begins.
    public let beginEntryDate: CalendarDate?
    /// Start date of the subscription period.
    public let beginPeriodDate: CalendarDate?
    /// End date of the subscription period.
    public let endPeriodDate: CalendarDate?
    /// Details about the order associated with the subscription.
    public let order: SubscriptionEntriesResponseItemOrder?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        beginEntryDate: CalendarDate? = nil,
        beginPeriodDate: CalendarDate? = nil,
        endPeriodDate: CalendarDate? = nil,
        order: SubscriptionEntriesResponseItemOrder? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.beginEntryDate = beginEntryDate
        self.beginPeriodDate = beginPeriodDate
        self.endPeriodDate = endPeriodDate
        self.order = order
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.beginEntryDate = try container.decodeIfPresent(CalendarDate.self, forKey: .beginEntryDate)
        self.beginPeriodDate = try container.decodeIfPresent(CalendarDate.self, forKey: .beginPeriodDate)
        self.endPeriodDate = try container.decodeIfPresent(CalendarDate.self, forKey: .endPeriodDate)
        self.order = try container.decodeIfPresent(SubscriptionEntriesResponseItemOrder.self, forKey: .order)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.beginEntryDate, forKey: .beginEntryDate)
        try container.encodeIfPresent(self.beginPeriodDate, forKey: .beginPeriodDate)
        try container.encodeIfPresent(self.endPeriodDate, forKey: .endPeriodDate)
        try container.encodeIfPresent(self.order, forKey: .order)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case beginEntryDate
        case beginPeriodDate
        case endPeriodDate
        case order
    }
}