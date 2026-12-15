import Foundation

/// Discount applied for buying 5 items.
public struct DiscountAppliedToProduct: Codable, Hashable, Sendable {
    /// The discount percentage.
    public let discountPercent: Double?
    /// The discount value.
    public let discountValue: Double?
    /// The display format for the discount.
    public let discountValueDisplay: String?
    /// The price per unit after the discount.
    public let unitPrice: Double?
    /// The display format for the unit price.
    public let unitPriceDisplay: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        discountPercent: Double? = nil,
        discountValue: Double? = nil,
        discountValueDisplay: String? = nil,
        unitPrice: Double? = nil,
        unitPriceDisplay: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.discountPercent = discountPercent
        self.discountValue = discountValue
        self.discountValueDisplay = discountValueDisplay
        self.unitPrice = unitPrice
        self.unitPriceDisplay = unitPriceDisplay
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.discountPercent = try container.decodeIfPresent(Double.self, forKey: .discountPercent)
        self.discountValue = try container.decodeIfPresent(Double.self, forKey: .discountValue)
        self.discountValueDisplay = try container.decodeIfPresent(String.self, forKey: .discountValueDisplay)
        self.unitPrice = try container.decodeIfPresent(Double.self, forKey: .unitPrice)
        self.unitPriceDisplay = try container.decodeIfPresent(String.self, forKey: .unitPriceDisplay)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.discountPercent, forKey: .discountPercent)
        try container.encodeIfPresent(self.discountValue, forKey: .discountValue)
        try container.encodeIfPresent(self.discountValueDisplay, forKey: .discountValueDisplay)
        try container.encodeIfPresent(self.unitPrice, forKey: .unitPrice)
        try container.encodeIfPresent(self.unitPriceDisplay, forKey: .unitPriceDisplay)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case discountPercent
        case discountValue
        case discountValueDisplay
        case unitPrice
        case unitPriceDisplay
    }
}