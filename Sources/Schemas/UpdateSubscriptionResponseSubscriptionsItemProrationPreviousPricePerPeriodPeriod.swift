import Foundation

/// The period details for the price.
public struct UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod: Codable, Hashable, Sendable {
    /// The number of periods.
    public let count: Int?
    /// The unit of time for the period.
    public let unit: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        count: Int? = nil,
        unit: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.count = count
        self.unit = unit
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.count = try container.decodeIfPresent(Int.self, forKey: .count)
        self.unit = try container.decodeIfPresent(String.self, forKey: .unit)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.count, forKey: .count)
        try container.encodeIfPresent(self.unit, forKey: .unit)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case count
        case unit
    }
}