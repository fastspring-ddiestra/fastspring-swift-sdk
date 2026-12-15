import Foundation

/// Pricing details for the previous billing period.
public struct UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod: Codable, Hashable, Sendable {
    /// The price amount for the previous period.
    public let amount: Double?
    /// The period details for the price.
    public let period: UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        amount: Double? = nil,
        period: UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.amount = amount
        self.period = period
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.amount = try container.decodeIfPresent(Double.self, forKey: .amount)
        self.period = try container.decodeIfPresent(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod.self, forKey: .period)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.amount, forKey: .amount)
        try container.encodeIfPresent(self.period, forKey: .period)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case amount
        case period
    }
}