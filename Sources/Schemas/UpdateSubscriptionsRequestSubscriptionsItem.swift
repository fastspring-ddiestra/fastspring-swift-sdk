import Foundation

public struct UpdateSubscriptionsRequestSubscriptionsItem: Codable, Hashable, Sendable {
    /// Unique identifier for the subscription.
    public let subscription: String
    /// Catalog product path of the new subscription product.
    public let product: String?
    /// Quantity of the product or add-on.
    public let quantity: Int?
    /// The next charge date for the subscription (UTC format or epoch time in milliseconds).
    public let next: Date?
    /// The end date for the subscription (YYYY-MM-DD format) or 0 for indefinite renewal.
    public let end: CalendarDate?
    /// Indicates whether the end date is explicitly set.
    public let isEndDateSet: Bool?
    /// Array of coupon codes applied to the subscription. Pass an empty array to remove coupons.
    public let coupons: [String]?
    /// List of add-on products to add, update, or remove for the subscription.
    public let addons: [UpdateSubscriptionsRequestSubscriptionsItemAddonsItem]?
    /// Pricing and discount details for the subscription.
    public let pricing: UpdateSubscriptionsRequestSubscriptionsItemPricing?
    /// If true, changes the subscription to manual renewal.
    public let manualRenew: Bool?
    /// Tax exemption ID to add or update for the subscription.
    public let taxExemptId: String?
    /// Set to null to resume a canceled subscription.
    public let deactivation: Nullable<String>?
    /// If true, calculates prorated charges or credits based on changes made. Any refunds are applied as a credit to the remaining period.
    ///
    /// The `prorate` parameter is not supported when updating the next charge date.
    public let prorate: Bool?
    /// If true, returns a preview of prorated charges and credits without committing the changes.
    public let preview: Bool?
    /// Number of remaining billing periods for the subscription. Set to null for indefinite renewal.
    public let remainingPeriods: Nullable<Int>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscription: String,
        product: String? = nil,
        quantity: Int? = nil,
        next: Date? = nil,
        end: CalendarDate? = nil,
        isEndDateSet: Bool? = nil,
        coupons: [String]? = nil,
        addons: [UpdateSubscriptionsRequestSubscriptionsItemAddonsItem]? = nil,
        pricing: UpdateSubscriptionsRequestSubscriptionsItemPricing? = nil,
        manualRenew: Bool? = nil,
        taxExemptId: String? = nil,
        deactivation: Nullable<String>? = nil,
        prorate: Bool? = nil,
        preview: Bool? = nil,
        remainingPeriods: Nullable<Int>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subscription = subscription
        self.product = product
        self.quantity = quantity
        self.next = next
        self.end = end
        self.isEndDateSet = isEndDateSet
        self.coupons = coupons
        self.addons = addons
        self.pricing = pricing
        self.manualRenew = manualRenew
        self.taxExemptId = taxExemptId
        self.deactivation = deactivation
        self.prorate = prorate
        self.preview = preview
        self.remainingPeriods = remainingPeriods
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subscription = try container.decode(String.self, forKey: .subscription)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.quantity = try container.decodeIfPresent(Int.self, forKey: .quantity)
        self.next = try container.decodeIfPresent(Date.self, forKey: .next)
        self.end = try container.decodeIfPresent(CalendarDate.self, forKey: .end)
        self.isEndDateSet = try container.decodeIfPresent(Bool.self, forKey: .isEndDateSet)
        self.coupons = try container.decodeIfPresent([String].self, forKey: .coupons)
        self.addons = try container.decodeIfPresent([UpdateSubscriptionsRequestSubscriptionsItemAddonsItem].self, forKey: .addons)
        self.pricing = try container.decodeIfPresent(UpdateSubscriptionsRequestSubscriptionsItemPricing.self, forKey: .pricing)
        self.manualRenew = try container.decodeIfPresent(Bool.self, forKey: .manualRenew)
        self.taxExemptId = try container.decodeIfPresent(String.self, forKey: .taxExemptId)
        self.deactivation = try container.decodeNullableIfPresent(String.self, forKey: .deactivation)
        self.prorate = try container.decodeIfPresent(Bool.self, forKey: .prorate)
        self.preview = try container.decodeIfPresent(Bool.self, forKey: .preview)
        self.remainingPeriods = try container.decodeNullableIfPresent(Int.self, forKey: .remainingPeriods)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeIfPresent(self.quantity, forKey: .quantity)
        try container.encodeIfPresent(self.next, forKey: .next)
        try container.encodeIfPresent(self.end, forKey: .end)
        try container.encodeIfPresent(self.isEndDateSet, forKey: .isEndDateSet)
        try container.encodeIfPresent(self.coupons, forKey: .coupons)
        try container.encodeIfPresent(self.addons, forKey: .addons)
        try container.encodeIfPresent(self.pricing, forKey: .pricing)
        try container.encodeIfPresent(self.manualRenew, forKey: .manualRenew)
        try container.encodeIfPresent(self.taxExemptId, forKey: .taxExemptId)
        try container.encodeNullableIfPresent(self.deactivation, forKey: .deactivation)
        try container.encodeIfPresent(self.prorate, forKey: .prorate)
        try container.encodeIfPresent(self.preview, forKey: .preview)
        try container.encodeNullableIfPresent(self.remainingPeriods, forKey: .remainingPeriods)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case subscription
        case product
        case quantity
        case next
        case end
        case isEndDateSet
        case coupons
        case addons
        case pricing
        case manualRenew
        case taxExemptId
        case deactivation
        case prorate
        case preview
        case remainingPeriods
    }
}