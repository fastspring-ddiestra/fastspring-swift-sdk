import Foundation

/// Discount amounts broken down by type.
public struct EstimateSubscriptionSuccessResponseDiscountTotals: Codable, Hashable, Sendable {
    /// Total discount from product-level pricing rules.
    public let productLevelDiscountTotal: Float?
    /// Human-readable product-level discount total.
    public let productLevelDiscountTotalDisplay: String?
    /// Total discount from applied coupon codes.
    public let couponLevelDiscountTotal: Float?
    /// Human-readable coupon-level discount total.
    public let couponLevelDiscountTotalDisplay: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        productLevelDiscountTotal: Float? = nil,
        productLevelDiscountTotalDisplay: String? = nil,
        couponLevelDiscountTotal: Float? = nil,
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
        self.productLevelDiscountTotal = try container.decodeIfPresent(Float.self, forKey: .productLevelDiscountTotal)
        self.productLevelDiscountTotalDisplay = try container.decodeIfPresent(String.self, forKey: .productLevelDiscountTotalDisplay)
        self.couponLevelDiscountTotal = try container.decodeIfPresent(Float.self, forKey: .couponLevelDiscountTotal)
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