import Foundation

/// Summary of discount totals.
public struct DiscountTotals: Codable, Hashable, Sendable {
    /// Total product-level discounts.
    public let productLevelDiscountTotal: Double?
    /// Formatted total product-level discounts.
    public let productLevelDiscountTotalDisplay: String?
    /// Total coupon-level discounts.
    public let couponLevelDiscountTotal: Double?
    /// Formatted total coupon-level discounts.
    public let couponLevelDiscountTotalDisplay: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        productLevelDiscountTotal: Double? = nil,
        productLevelDiscountTotalDisplay: String? = nil,
        couponLevelDiscountTotal: Double? = nil,
        couponLevelDiscountTotalDisplay: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.productLevelDiscountTotal = productLevelDiscountTotal
        self.productLevelDiscountTotalDisplay = productLevelDiscountTotalDisplay
        self.couponLevelDiscountTotal = couponLevelDiscountTotal
        self.couponLevelDiscountTotalDisplay = couponLevelDiscountTotalDisplay
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.productLevelDiscountTotal = try container.decodeIfPresent(Double.self, forKey: .productLevelDiscountTotal)
        self.productLevelDiscountTotalDisplay = try container.decodeIfPresent(String.self, forKey: .productLevelDiscountTotalDisplay)
        self.couponLevelDiscountTotal = try container.decodeIfPresent(Double.self, forKey: .couponLevelDiscountTotal)
        self.couponLevelDiscountTotalDisplay = try container.decodeIfPresent(String.self, forKey: .couponLevelDiscountTotalDisplay)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.productLevelDiscountTotal, forKey: .productLevelDiscountTotal)
        try container.encodeIfPresent(self.productLevelDiscountTotalDisplay, forKey: .productLevelDiscountTotalDisplay)
        try container.encodeIfPresent(self.couponLevelDiscountTotal, forKey: .couponLevelDiscountTotal)
        try container.encodeIfPresent(self.couponLevelDiscountTotalDisplay, forKey: .couponLevelDiscountTotalDisplay)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case productLevelDiscountTotal
        case productLevelDiscountTotalDisplay
        case couponLevelDiscountTotal
        case couponLevelDiscountTotalDisplay
    }
}