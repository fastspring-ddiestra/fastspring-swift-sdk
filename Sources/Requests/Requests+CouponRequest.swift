import Foundation

extension Requests {
    public struct CouponRequest: Codable, Hashable, Sendable {
        /// Unique coupon path identifier. Accepts alphanumeric characters, hyphens, and underscores only.
        public let coupon: String
        /// **(Beta)** Applies the discount to the entire order subtotal
        /// rather than individual line items. The discount is proportionally
        /// allocated across eligible items, excluding add-ons and fees.
        /// Taxes are calculated after the discount is applied.
        ///
        /// **This field is part of the closed, invite-only Order-Level
        /// Coupons beta.** Only accounts enrolled in the beta can set this
        /// field to `true`.
        ///
        /// When `true`, the following values are server-enforced regardless
        /// of what is sent in the request:
        ///
        /// | Field | Enforced value |
        /// |---|---|
        /// | `combine` | `true` |
        /// | `applyDiscountImmediately` | `true` |
        /// | `discountPeriodCount` | `1` |
        ///
        /// The `discount.type` must be `flat` when `orderLevelDiscount`
        /// is `true`.
        public let orderLevelDiscount: Bool?
        /// Enables multi-tier discount mode for tiered subscription offers.
        /// When `true`, the `discounts` array is required in place of the
        /// `discount` object. Cannot be `true` if `orderLevelDiscount`
        /// is `true`.
        public let hasMultiDiscount: Bool?
        public let discount: DiscountConfig?
        /// Array of multi-tier discount configurations. Required when
        /// `hasMultiDiscount` is `true`. Tiers are automatically sorted
        /// descending by duration.
        ///
        /// Constraints:
        /// - Must contain between 2 and 25 tiers.
        /// - A product path may only appear in one tier.
        /// - At most one tier may omit the `products` array (applies to
        ///   all products).
        public let discounts: [MultiDiscountTier]?
        /// Number of billing periods the discount applies to. Accepts
        /// values from `0` to `365`. `0` is treated as unlimited and
        /// stored as `null` in the response.
        ///
        /// Ignored and forced to `1` when `orderLevelDiscount` is `true`.
        public let discountPeriodCount: Int?
        /// Applies the discount starting in the first billing period rather
        /// than the next renewal period. Requires a feature flag on your
        /// account.
        ///
        /// Ignored and forced to `true` when `orderLevelDiscount` is `true`.
        public let applyDiscountImmediately: Bool?
        /// Allows this discount to stack with other active discounts. Forced to `true` when `orderLevelDiscount` is `true`.
        public let combine: Bool?
        /// Automatically selects the most favorable discount for the
        /// customer when multiple discounts are applicable. Only applies
        /// when `combine` is `false`. Requires a feature flag on your
        /// account.
        ///
        /// **Note:** This field is accepted without error but has no effect
        /// until the feature flag is enabled. It is not returned in GET
        /// responses.
        public let autoSelectDiscount: Bool?
        /// Localized description of the discount, visible to customers at
        /// checkout. Provide each translation as a key-value pair using the
        /// ISO 639-1 language code as the key (e.g. `en`, `de`, `fr`).
        public let reason: CouponRequestReason?
        /// Maximum number of times this discount can be applied across all
        /// customers and codes. `0` means unlimited.
        ///
        /// **Note:** This value is returned as a string in GET responses.
        /// `0` sent → `""` received. Both represent unlimited.
        public let limit: Int?
        public let available: Availability?
        /// Coupon codes that activate this discount at checkout.
        ///
        /// **Code handling**
        ///
        /// - **Case:** Codes are normalized to uppercase on storage.
        ///   `summer10` and `SUMMER10` are stored as the same code.
        /// - **Duplicates:** Duplicate codes within this array are
        ///   accepted without error and echoed verbatim in the response,
        ///   but storage silently dedupes (case-insensitively) to a
        ///   single entry per unique code. Call
        ///   `GET /coupons/{coupon_id}/codes` after the write to
        ///   confirm the stored state.
        /// - **Format:** Alphanumeric characters, hyphens, and
        ///   underscores only. Spaces and other special characters are
        ///   rejected.
        public let codes: [String]?
        /// Product path identifiers this discount applies to. An empty array applies the discount to all eligible products.
        public let products: [String]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            coupon: String,
            orderLevelDiscount: Bool? = nil,
            hasMultiDiscount: Bool? = nil,
            discount: DiscountConfig? = nil,
            discounts: [MultiDiscountTier]? = nil,
            discountPeriodCount: Int? = nil,
            applyDiscountImmediately: Bool? = nil,
            combine: Bool? = nil,
            autoSelectDiscount: Bool? = nil,
            reason: CouponRequestReason? = nil,
            limit: Int? = nil,
            available: Availability? = nil,
            codes: [String]? = nil,
            products: [String]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.coupon = coupon
            self.orderLevelDiscount = orderLevelDiscount
            self.hasMultiDiscount = hasMultiDiscount
            self.discount = discount
            self.discounts = discounts
            self.discountPeriodCount = discountPeriodCount
            self.applyDiscountImmediately = applyDiscountImmediately
            self.combine = combine
            self.autoSelectDiscount = autoSelectDiscount
            self.reason = reason
            self.limit = limit
            self.available = available
            self.codes = codes
            self.products = products
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.coupon = try container.decode(String.self, forKey: .coupon)
            self.orderLevelDiscount = try container.decodeIfPresent(Bool.self, forKey: .orderLevelDiscount)
            self.hasMultiDiscount = try container.decodeIfPresent(Bool.self, forKey: .hasMultiDiscount)
            self.discount = try container.decodeIfPresent(DiscountConfig.self, forKey: .discount)
            self.discounts = try container.decodeIfPresent([MultiDiscountTier].self, forKey: .discounts)
            self.discountPeriodCount = try container.decodeIfPresent(Int.self, forKey: .discountPeriodCount)
            self.applyDiscountImmediately = try container.decodeIfPresent(Bool.self, forKey: .applyDiscountImmediately)
            self.combine = try container.decodeIfPresent(Bool.self, forKey: .combine)
            self.autoSelectDiscount = try container.decodeIfPresent(Bool.self, forKey: .autoSelectDiscount)
            self.reason = try container.decodeIfPresent(CouponRequestReason.self, forKey: .reason)
            self.limit = try container.decodeIfPresent(Int.self, forKey: .limit)
            self.available = try container.decodeIfPresent(Availability.self, forKey: .available)
            self.codes = try container.decodeIfPresent([String].self, forKey: .codes)
            self.products = try container.decodeIfPresent([String].self, forKey: .products)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.coupon, forKey: .coupon)
            try container.encodeIfPresent(self.orderLevelDiscount, forKey: .orderLevelDiscount)
            try container.encodeIfPresent(self.hasMultiDiscount, forKey: .hasMultiDiscount)
            try container.encodeIfPresent(self.discount, forKey: .discount)
            try container.encodeIfPresent(self.discounts, forKey: .discounts)
            try container.encodeIfPresent(self.discountPeriodCount, forKey: .discountPeriodCount)
            try container.encodeIfPresent(self.applyDiscountImmediately, forKey: .applyDiscountImmediately)
            try container.encodeIfPresent(self.combine, forKey: .combine)
            try container.encodeIfPresent(self.autoSelectDiscount, forKey: .autoSelectDiscount)
            try container.encodeIfPresent(self.reason, forKey: .reason)
            try container.encodeIfPresent(self.limit, forKey: .limit)
            try container.encodeIfPresent(self.available, forKey: .available)
            try container.encodeIfPresent(self.codes, forKey: .codes)
            try container.encodeIfPresent(self.products, forKey: .products)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case coupon
            case orderLevelDiscount
            case hasMultiDiscount
            case discount
            case discounts
            case discountPeriodCount
            case applyDiscountImmediately
            case combine
            case autoSelectDiscount
            case reason
            case limit
            case available
            case codes
            case products
        }
    }
}