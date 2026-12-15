import Foundation

extension Requests {
    public struct EstimateSubscriptionsRequest: Codable, Hashable, Sendable {
        /// Unique identifier for the subscription.
        public let subscription: String
        /// Product identifier for the subscription change.
        public let product: String?
        /// Quantity of the product.
        public let quantity: Int?
        /// Pricing details for the subscription.
        public let pricing: EstimateSubscriptionsRequestPricing?
        /// List of add-ons included in the subscription.
        public let addons: [EstimateSubscriptionsRequestAddonsItem]?
        /// Indicates whether the subscription change should be prorated.
        public let prorate: Bool?
        /// Array of coupon codes to be applied to the subscription.
        public let coupons: [String]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            subscription: String,
            product: String? = nil,
            quantity: Int? = nil,
            pricing: EstimateSubscriptionsRequestPricing? = nil,
            addons: [EstimateSubscriptionsRequestAddonsItem]? = nil,
            prorate: Bool? = nil,
            coupons: [String]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.subscription = subscription
            self.product = product
            self.quantity = quantity
            self.pricing = pricing
            self.addons = addons
            self.prorate = prorate
            self.coupons = coupons
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.subscription = try container.decode(String.self, forKey: .subscription)
            self.product = try container.decodeIfPresent(String.self, forKey: .product)
            self.quantity = try container.decodeIfPresent(Int.self, forKey: .quantity)
            self.pricing = try container.decodeIfPresent(EstimateSubscriptionsRequestPricing.self, forKey: .pricing)
            self.addons = try container.decodeIfPresent([EstimateSubscriptionsRequestAddonsItem].self, forKey: .addons)
            self.prorate = try container.decodeIfPresent(Bool.self, forKey: .prorate)
            self.coupons = try container.decodeIfPresent([String].self, forKey: .coupons)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.subscription, forKey: .subscription)
            try container.encodeIfPresent(self.product, forKey: .product)
            try container.encodeIfPresent(self.quantity, forKey: .quantity)
            try container.encodeIfPresent(self.pricing, forKey: .pricing)
            try container.encodeIfPresent(self.addons, forKey: .addons)
            try container.encodeIfPresent(self.prorate, forKey: .prorate)
            try container.encodeIfPresent(self.coupons, forKey: .coupons)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case subscription
            case product
            case quantity
            case pricing
            case addons
            case prorate
            case coupons
        }
    }
}