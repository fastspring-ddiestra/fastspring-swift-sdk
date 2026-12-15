import Foundation

public struct ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItemDiscountTiersItem: Codable, Hashable, Sendable {
    /// Minimum quantity for this tier.
    public let min: Int?
    /// Unit net price with tax in this tier.
    public let withTaxUnitNetPrice: Double?
    /// Unit net price without tax for this tier.
    public let withoutTaxUnitNetPrice: Double?
    /// Per-unit discount amount without tax.
    public let withoutTaxUnitDiscountAmount: Double?
    /// Per-unit discount amount with tax included.
    public let withTaxUnitDiscountAmount: Double?
    /// Discount percentage for this tier.
    public let discountPercent: Double?
    /// Discount type (e.g., VOLUME_PERCENT_OFF).
    public let type: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        min: Int? = nil,
        withTaxUnitNetPrice: Double? = nil,
        withoutTaxUnitNetPrice: Double? = nil,
        withoutTaxUnitDiscountAmount: Double? = nil,
        withTaxUnitDiscountAmount: Double? = nil,
        discountPercent: Double? = nil,
        type: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.min = min
        self.withTaxUnitNetPrice = withTaxUnitNetPrice
        self.withoutTaxUnitNetPrice = withoutTaxUnitNetPrice
        self.withoutTaxUnitDiscountAmount = withoutTaxUnitDiscountAmount
        self.withTaxUnitDiscountAmount = withTaxUnitDiscountAmount
        self.discountPercent = discountPercent
        self.type = type
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.min = try container.decodeIfPresent(Int.self, forKey: .min)
        self.withTaxUnitNetPrice = try container.decodeIfPresent(Double.self, forKey: .withTaxUnitNetPrice)
        self.withoutTaxUnitNetPrice = try container.decodeIfPresent(Double.self, forKey: .withoutTaxUnitNetPrice)
        self.withoutTaxUnitDiscountAmount = try container.decodeIfPresent(Double.self, forKey: .withoutTaxUnitDiscountAmount)
        self.withTaxUnitDiscountAmount = try container.decodeIfPresent(Double.self, forKey: .withTaxUnitDiscountAmount)
        self.discountPercent = try container.decodeIfPresent(Double.self, forKey: .discountPercent)
        self.type = try container.decodeIfPresent(String.self, forKey: .type)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.min, forKey: .min)
        try container.encodeIfPresent(self.withTaxUnitNetPrice, forKey: .withTaxUnitNetPrice)
        try container.encodeIfPresent(self.withoutTaxUnitNetPrice, forKey: .withoutTaxUnitNetPrice)
        try container.encodeIfPresent(self.withoutTaxUnitDiscountAmount, forKey: .withoutTaxUnitDiscountAmount)
        try container.encodeIfPresent(self.withTaxUnitDiscountAmount, forKey: .withTaxUnitDiscountAmount)
        try container.encodeIfPresent(self.discountPercent, forKey: .discountPercent)
        try container.encodeIfPresent(self.type, forKey: .type)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case min
        case withTaxUnitNetPrice
        case withoutTaxUnitNetPrice
        case withoutTaxUnitDiscountAmount
        case withTaxUnitDiscountAmount
        case discountPercent
        case type
    }
}