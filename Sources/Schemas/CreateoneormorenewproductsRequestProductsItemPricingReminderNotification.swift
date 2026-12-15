import Foundation

/// Reminder notification settings.
public struct CreateoneormorenewproductsRequestProductsItemPricingReminderNotification: Codable, Hashable, Sendable {
    /// Whether reminder notifications are enabled.
    public let enabled: Bool?
    /// Interval for reminder notifications.
    public let interval: CreateoneormorenewproductsRequestProductsItemPricingReminderNotificationInterval?
    /// Length of the reminder interval (e.g., 1 week).
    public let intervalLength: Int?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        enabled: Bool? = nil,
        interval: CreateoneormorenewproductsRequestProductsItemPricingReminderNotificationInterval? = nil,
        intervalLength: Int? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.enabled = enabled
        self.interval = interval
        self.intervalLength = intervalLength
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.enabled = try container.decodeIfPresent(Bool.self, forKey: .enabled)
        self.interval = try container.decodeIfPresent(CreateoneormorenewproductsRequestProductsItemPricingReminderNotificationInterval.self, forKey: .interval)
        self.intervalLength = try container.decodeIfPresent(Int.self, forKey: .intervalLength)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.enabled, forKey: .enabled)
        try container.encodeIfPresent(self.interval, forKey: .interval)
        try container.encodeIfPresent(self.intervalLength, forKey: .intervalLength)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case enabled
        case interval
        case intervalLength
    }
}