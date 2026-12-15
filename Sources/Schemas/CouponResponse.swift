import Foundation

/// Full coupon details.
public struct CouponResponse: Codable, Hashable, Sendable {
    /// Unique coupon path identifier.
    public let coupon: String?
    public let discount: DiscountResponseConfig?
    /// Number of billing periods the discount applies to. `null` means unlimited.
    public let discountPeriodCount: Nullable<Int>?
    /// Indicates the discount applies starting in the first billing
    /// period.
    ///
    /// **Note:** Only present in the response when `true`. Absence
    /// of this field indicates `false`.
    public let applyDiscountImmediately: Bool?
    /// Indicates whether this discount stacks with other active discounts.
    public let combine: Bool?
    /// **(Beta)** Indicates the discount applies to the entire order
    /// subtotal. Only returned for coupons created by accounts enrolled
    /// in the closed Order-Level Coupons beta.
    ///
    /// **Note:** Only present in the response when `true`. Absence
    /// of this field indicates `false`.
    public let orderLevelDiscount: Bool?
    /// Localized discount description. Returns `{}` when no reason is configured.
    public let reason: [String: String]?
    /// Maximum number of times this discount can be applied. Returns
    /// as a string. `""` means unlimited.
    ///
    /// **Note:** Sending `limit: 0` on create or update is stored
    /// and returned as `""`.
    public let limit: String?
    /// Active date range for the coupon. Returns `{}` when no date restrictions are configured.
    public let available: CouponResponseAvailable?
    /// Coupon codes associated with this coupon.
    ///
    /// **Code handling**
    ///
    /// - **Case:** Codes are normalized to uppercase on storage. A
    ///   code submitted as `summer10` is stored and returned as
    ///   `SUMMER10`. Case is not preserved — treat the uppercased
    ///   form as canonical.
    /// - **Pagination:** Limited to 1,000 items on this endpoint.
    ///   Use `GET /coupons/{coupon_id}/codes` to retrieve the
    ///   full list for coupons with more than 1,000 codes.
    public let codes: [String]?
    /// Product path identifiers this discount applies to. Returns an empty array if the discount applies to all products. Returns full product objects when the `expand` query parameter is `true`.
    public let products: [JSONValue]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        coupon: String? = nil,
        discount: DiscountResponseConfig? = nil,
        discountPeriodCount: Nullable<Int>? = nil,
        applyDiscountImmediately: Bool? = nil,
        combine: Bool? = nil,
        orderLevelDiscount: Bool? = nil,
        reason: [String: String]? = nil,
        limit: String? = nil,
        available: CouponResponseAvailable? = nil,
        codes: [String]? = nil,
        products: [JSONValue]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.coupon = coupon
        self.discount = discount
        self.discountPeriodCount = discountPeriodCount
        self.applyDiscountImmediately = applyDiscountImmediately
        self.combine = combine
        self.orderLevelDiscount = orderLevelDiscount
        self.reason = reason
        self.limit = limit
        self.available = available
        self.codes = codes
        self.products = products
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.coupon = try container.decodeIfPresent(String.self, forKey: .coupon)
        self.discount = try container.decodeIfPresent(DiscountResponseConfig.self, forKey: .discount)
        self.discountPeriodCount = try container.decodeNullableIfPresent(Int.self, forKey: .discountPeriodCount)
        self.applyDiscountImmediately = try container.decodeIfPresent(Bool.self, forKey: .applyDiscountImmediately)
        self.combine = try container.decodeIfPresent(Bool.self, forKey: .combine)
        self.orderLevelDiscount = try container.decodeIfPresent(Bool.self, forKey: .orderLevelDiscount)
        self.reason = try container.decodeIfPresent([String: String].self, forKey: .reason)
        self.limit = try container.decodeIfPresent(String.self, forKey: .limit)
        self.available = try container.decodeIfPresent(CouponResponseAvailable.self, forKey: .available)
        self.codes = try container.decodeIfPresent([String].self, forKey: .codes)
        self.products = try container.decodeIfPresent([JSONValue].self, forKey: .products)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.coupon, forKey: .coupon)
        try container.encodeIfPresent(self.discount, forKey: .discount)
        try container.encodeNullableIfPresent(self.discountPeriodCount, forKey: .discountPeriodCount)
        try container.encodeIfPresent(self.applyDiscountImmediately, forKey: .applyDiscountImmediately)
        try container.encodeIfPresent(self.combine, forKey: .combine)
        try container.encodeIfPresent(self.orderLevelDiscount, forKey: .orderLevelDiscount)
        try container.encodeIfPresent(self.reason, forKey: .reason)
        try container.encodeIfPresent(self.limit, forKey: .limit)
        try container.encodeIfPresent(self.available, forKey: .available)
        try container.encodeIfPresent(self.codes, forKey: .codes)
        try container.encodeIfPresent(self.products, forKey: .products)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case coupon
        case discount
        case discountPeriodCount
        case applyDiscountImmediately
        case combine
        case orderLevelDiscount
        case reason
        case limit
        case available
        case codes
        case products
    }
}