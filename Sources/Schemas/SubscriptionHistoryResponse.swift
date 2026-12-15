import Foundation

/// Response schema for subscription changes.
public struct SubscriptionHistoryResponse: Codable, Hashable, Sendable {
    /// The currency in which the transactions are made.
    public let currency: String?
    /// The timezone associated with the changes.
    public let timezone: String?
    /// List of changes associated with the subscription.
    public let changes: [SubscriptionHistoryResponseChangesItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        currency: String? = nil,
        timezone: String? = nil,
        changes: [SubscriptionHistoryResponseChangesItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.currency = currency
        self.timezone = timezone
        self.changes = changes
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.currency = try container.decodeIfPresent(String.self, forKey: .currency)
        self.timezone = try container.decodeIfPresent(String.self, forKey: .timezone)
        self.changes = try container.decodeIfPresent([SubscriptionHistoryResponseChangesItem].self, forKey: .changes)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.currency, forKey: .currency)
        try container.encodeIfPresent(self.timezone, forKey: .timezone)
        try container.encodeIfPresent(self.changes, forKey: .changes)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case currency
        case timezone
        case changes
    }
}