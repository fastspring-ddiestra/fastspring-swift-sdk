import Foundation

/// Details about the regular billing period.
public struct UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod: Codable, Hashable, Sendable {
    /// Time unit for the billing period.
    public let unit: String?
    /// Number of units in the billing period.
    public let unitCount: Int?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        unit: String? = nil,
        unitCount: Int? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.unit = unit
        self.unitCount = unitCount
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.unit = try container.decodeIfPresent(String.self, forKey: .unit)
        self.unitCount = try container.decodeIfPresent(Int.self, forKey: .unitCount)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.unit, forKey: .unit)
        try container.encodeIfPresent(self.unitCount, forKey: .unitCount)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case unit
        case unitCount
    }
}