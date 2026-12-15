import Foundation

/// Overdue notification settings.
public struct CreateoneormorenewproductsRequestProductsItemPricingOverdueNotification: Codable, Hashable, Sendable {
    /// Whether overdue notifications are enabled.
    public let enabled: Bool?
    /// Interval for overdue notifications.
    public let interval: CreateoneormorenewproductsRequestProductsItemPricingOverdueNotificationInterval?
    /// Length of the overdue notification interval (e.g., 1 week).
    public let intervalLength: Int?
    /// Total number of times an overdue notification will be sent over the interval length.
    public let amount: Int?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        enabled: Bool? = nil,
        interval: CreateoneormorenewproductsRequestProductsItemPricingOverdueNotificationInterval? = nil,
        intervalLength: Int? = nil,
        amount: Int? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.enabled = enabled
        self.interval = interval
        self.intervalLength = intervalLength
        self.amount = amount
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.enabled = try container.decodeIfPresent(Bool.self, forKey: .enabled)
        self.interval = try container.decodeIfPresent(CreateoneormorenewproductsRequestProductsItemPricingOverdueNotificationInterval.self, forKey: .interval)
        self.intervalLength = try container.decodeIfPresent(Int.self, forKey: .intervalLength)
        self.amount = try container.decodeIfPresent(Int.self, forKey: .amount)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.enabled, forKey: .enabled)
        try container.encodeIfPresent(self.interval, forKey: .interval)
        try container.encodeIfPresent(self.intervalLength, forKey: .intervalLength)
        try container.encodeIfPresent(self.amount, forKey: .amount)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case enabled
        case interval
        case intervalLength
        case amount
    }
}