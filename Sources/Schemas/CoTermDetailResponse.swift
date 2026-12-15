import Foundation

/// Flattened response structure used when retrieving group details via GET.
public struct CoTermDetailResponse: Codable, Hashable, Sendable {
    /// The action performed.
    public let action: String?
    /// The result of the operation.
    public let result: String?
    /// Unique identifier for the co-term group.
    public let coTermGroupId: String?
    /// Display name of the group.
    public let displayName: String?
    /// Account ID associated with the group.
    public let account: String?
    /// The ID of the order that initiated the group.
    public let initialOrder: String?
    /// Timestamp of the next billing period start.
    public let nextPeriodDate: Int64?
    /// Human-readable display of the next billing date.
    public let nextPeriodDateDisplay: String?
    /// ISO8601 formatted string of the next billing date.
    public let nextPeriodDateDisplayIso8601: String?
    public let groupingCriteria: GroupingCriteria?
    /// List of subscriptions currently in the group.
    public let subscriptions: [SubscriptionDetail]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String? = nil,
        result: String? = nil,
        coTermGroupId: String? = nil,
        displayName: String? = nil,
        account: String? = nil,
        initialOrder: String? = nil,
        nextPeriodDate: Int64? = nil,
        nextPeriodDateDisplay: String? = nil,
        nextPeriodDateDisplayIso8601: String? = nil,
        groupingCriteria: GroupingCriteria? = nil,
        subscriptions: [SubscriptionDetail]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.result = result
        self.coTermGroupId = coTermGroupId
        self.displayName = displayName
        self.account = account
        self.initialOrder = initialOrder
        self.nextPeriodDate = nextPeriodDate
        self.nextPeriodDateDisplay = nextPeriodDateDisplay
        self.nextPeriodDateDisplayIso8601 = nextPeriodDateDisplayIso8601
        self.groupingCriteria = groupingCriteria
        self.subscriptions = subscriptions
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.coTermGroupId = try container.decodeIfPresent(String.self, forKey: .coTermGroupId)
        self.displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
        self.account = try container.decodeIfPresent(String.self, forKey: .account)
        self.initialOrder = try container.decodeIfPresent(String.self, forKey: .initialOrder)
        self.nextPeriodDate = try container.decodeIfPresent(Int64.self, forKey: .nextPeriodDate)
        self.nextPeriodDateDisplay = try container.decodeIfPresent(String.self, forKey: .nextPeriodDateDisplay)
        self.nextPeriodDateDisplayIso8601 = try container.decodeIfPresent(String.self, forKey: .nextPeriodDateDisplayIso8601)
        self.groupingCriteria = try container.decodeIfPresent(GroupingCriteria.self, forKey: .groupingCriteria)
        self.subscriptions = try container.decodeIfPresent([SubscriptionDetail].self, forKey: .subscriptions)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.coTermGroupId, forKey: .coTermGroupId)
        try container.encodeIfPresent(self.displayName, forKey: .displayName)
        try container.encodeIfPresent(self.account, forKey: .account)
        try container.encodeIfPresent(self.initialOrder, forKey: .initialOrder)
        try container.encodeIfPresent(self.nextPeriodDate, forKey: .nextPeriodDate)
        try container.encodeIfPresent(self.nextPeriodDateDisplay, forKey: .nextPeriodDateDisplay)
        try container.encodeIfPresent(self.nextPeriodDateDisplayIso8601, forKey: .nextPeriodDateDisplayIso8601)
        try container.encodeIfPresent(self.groupingCriteria, forKey: .groupingCriteria)
        try container.encodeIfPresent(self.subscriptions, forKey: .subscriptions)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case result
        case coTermGroupId
        case displayName
        case account
        case initialOrder
        case nextPeriodDate
        case nextPeriodDateDisplay
        case nextPeriodDateDisplayIso8601 = "nextPeriodDateDisplayISO8601"
        case groupingCriteria
        case subscriptions
    }
}