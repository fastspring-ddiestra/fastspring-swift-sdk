import Foundation

/// A single discount tier within a multi-tier configuration.
public struct MultiDiscountTier: Codable, Hashable, Sendable {
    /// Discount type for this tier.
    public let type: MultiDiscountTierType?
    /// Percentage amount for this tier. Required when `type` is `percent`. Decimal values are accepted.
    public let percent: Double?
    /// Per-currency flat discount amounts for this tier. Required when `type` is `flat`.
    public let amount: MultiDiscountTierAmount?
    /// Product path identifiers this tier applies to. Omit to apply this tier to all products. At most one tier per coupon may omit this field.
    public let products: [String]?
    /// Number of billing periods this tier's discount applies to.
    public let discountPeriodCount: Int?
    /// Applies this tier's discount starting in the first billing period rather than the next renewal period.
    public let applyDiscountImmediately: Bool?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        type: MultiDiscountTierType? = nil,
        percent: Double? = nil,
        amount: MultiDiscountTierAmount? = nil,
        products: [String]? = nil,
        discountPeriodCount: Int? = nil,
        applyDiscountImmediately: Bool? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.type = type
        self.percent = percent
        self.amount = amount
        self.products = products
        self.discountPeriodCount = discountPeriodCount
        self.applyDiscountImmediately = applyDiscountImmediately
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.decodeIfPresent(MultiDiscountTierType.self, forKey: .type)
        self.percent = try container.decodeIfPresent(Double.self, forKey: .percent)
        self.amount = try container.decodeIfPresent(MultiDiscountTierAmount.self, forKey: .amount)
        self.products = try container.decodeIfPresent([String].self, forKey: .products)
        self.discountPeriodCount = try container.decodeIfPresent(Int.self, forKey: .discountPeriodCount)
        self.applyDiscountImmediately = try container.decodeIfPresent(Bool.self, forKey: .applyDiscountImmediately)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.type, forKey: .type)
        try container.encodeIfPresent(self.percent, forKey: .percent)
        try container.encodeIfPresent(self.amount, forKey: .amount)
        try container.encodeIfPresent(self.products, forKey: .products)
        try container.encodeIfPresent(self.discountPeriodCount, forKey: .discountPeriodCount)
        try container.encodeIfPresent(self.applyDiscountImmediately, forKey: .applyDiscountImmediately)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
        case percent
        case amount
        case products
        case discountPeriodCount
        case applyDiscountImmediately
    }
}