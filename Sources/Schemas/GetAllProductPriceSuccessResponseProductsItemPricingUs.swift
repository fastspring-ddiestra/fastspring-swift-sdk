import Foundation

/// Pricing details for the US region.
public struct GetAllProductPriceSuccessResponseProductsItemPricingUs: Codable, Hashable, Sendable {
    /// The currency used for the price.
    public let currency: String?
    /// The price of the product.
    public let price: Double?
    /// The price display format.
    public let display: String?
    /// Discounts applied based on quantity, keys are numeric strings.
    public let quantityDiscount: [String: DiscountAppliedToProduct]?
    /// Reason for the discount, keyed by language code (for example `{"en": "Seasonal Promotion"}`). When the product has no discount, the API returns the literal string `"null"` instead of an object.
    public let discountReason: GetAllProductPriceSuccessResponseProductsItemPricingUsDiscountReason?
    /// The number of periods the discount is valid for. When the product has no discount, the API returns the literal string `"null"` instead of a number.
    public let discountPeriodCount: GetAllProductPriceSuccessResponseProductsItemPricingUsDiscountPeriodCount?
    /// Availability period for the pricing.
    public let available: GetAllProductPriceSuccessResponseProductsItemPricingUsAvailable?
    /// The setup fee for the product.
    public let setupFeePrice: Double?
    /// The display format for the setup fee.
    public let setupFeePriceDisplay: String?
    /// Reason for the setup fee.
    public let setupFeeReason: GetAllProductPriceSuccessResponseProductsItemPricingUsSetupFeeReason?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        currency: String? = nil,
        price: Double? = nil,
        display: String? = nil,
        quantityDiscount: [String: DiscountAppliedToProduct]? = nil,
        discountReason: GetAllProductPriceSuccessResponseProductsItemPricingUsDiscountReason? = nil,
        discountPeriodCount: GetAllProductPriceSuccessResponseProductsItemPricingUsDiscountPeriodCount? = nil,
        available: GetAllProductPriceSuccessResponseProductsItemPricingUsAvailable? = nil,
        setupFeePrice: Double? = nil,
        setupFeePriceDisplay: String? = nil,
        setupFeeReason: GetAllProductPriceSuccessResponseProductsItemPricingUsSetupFeeReason? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.currency = currency
        self.price = price
        self.display = display
        self.quantityDiscount = quantityDiscount
        self.discountReason = discountReason
        self.discountPeriodCount = discountPeriodCount
        self.available = available
        self.setupFeePrice = setupFeePrice
        self.setupFeePriceDisplay = setupFeePriceDisplay
        self.setupFeeReason = setupFeeReason
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.currency = try container.decodeIfPresent(String.self, forKey: .currency)
        self.price = try container.decodeIfPresent(Double.self, forKey: .price)
        self.display = try container.decodeIfPresent(String.self, forKey: .display)
        self.quantityDiscount = try container.decodeIfPresent([String: DiscountAppliedToProduct].self, forKey: .quantityDiscount)
        self.discountReason = try container.decodeIfPresent(GetAllProductPriceSuccessResponseProductsItemPricingUsDiscountReason.self, forKey: .discountReason)
        self.discountPeriodCount = try container.decodeIfPresent(GetAllProductPriceSuccessResponseProductsItemPricingUsDiscountPeriodCount.self, forKey: .discountPeriodCount)
        self.available = try container.decodeIfPresent(GetAllProductPriceSuccessResponseProductsItemPricingUsAvailable.self, forKey: .available)
        self.setupFeePrice = try container.decodeIfPresent(Double.self, forKey: .setupFeePrice)
        self.setupFeePriceDisplay = try container.decodeIfPresent(String.self, forKey: .setupFeePriceDisplay)
        self.setupFeeReason = try container.decodeIfPresent(GetAllProductPriceSuccessResponseProductsItemPricingUsSetupFeeReason.self, forKey: .setupFeeReason)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.currency, forKey: .currency)
        try container.encodeIfPresent(self.price, forKey: .price)
        try container.encodeIfPresent(self.display, forKey: .display)
        try container.encodeIfPresent(self.quantityDiscount, forKey: .quantityDiscount)
        try container.encodeIfPresent(self.discountReason, forKey: .discountReason)
        try container.encodeIfPresent(self.discountPeriodCount, forKey: .discountPeriodCount)
        try container.encodeIfPresent(self.available, forKey: .available)
        try container.encodeIfPresent(self.setupFeePrice, forKey: .setupFeePrice)
        try container.encodeIfPresent(self.setupFeePriceDisplay, forKey: .setupFeePriceDisplay)
        try container.encodeIfPresent(self.setupFeeReason, forKey: .setupFeeReason)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case currency
        case price
        case display
        case quantityDiscount
        case discountReason
        case discountPeriodCount
        case available
        case setupFeePrice
        case setupFeePriceDisplay
        case setupFeeReason
    }
}