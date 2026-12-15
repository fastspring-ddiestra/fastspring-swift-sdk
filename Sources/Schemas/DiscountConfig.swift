import Foundation

/// Discount type and amount configuration.
public struct DiscountConfig: Codable, Hashable, Sendable {
    /// Discount type. **(Beta)** Must be `flat` when `orderLevelDiscount` is `true`.
    public let type: DiscountConfigType?
    /// Percentage amount to discount. Required when `type` is `percent`. Decimal values are accepted.
    public let percent: Double?
    /// Per-currency flat discount amounts. Required when `type` is `flat`. All values must be greater than `0`.
    public let amount: DiscountConfigAmount?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        type: DiscountConfigType? = nil,
        percent: Double? = nil,
        amount: DiscountConfigAmount? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.type = type
        self.percent = percent
        self.amount = amount
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.decodeIfPresent(DiscountConfigType.self, forKey: .type)
        self.percent = try container.decodeIfPresent(Double.self, forKey: .percent)
        self.amount = try container.decodeIfPresent(DiscountConfigAmount.self, forKey: .amount)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.type, forKey: .type)
        try container.encodeIfPresent(self.percent, forKey: .percent)
        try container.encodeIfPresent(self.amount, forKey: .amount)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
        case percent
        case amount
    }
}