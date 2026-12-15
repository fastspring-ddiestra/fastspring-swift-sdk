import Foundation

public struct ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItem: Codable, Hashable, Sendable {
    /// Product path for pricing context.
    public let path: String?
    /// Displayed list price per unit.
    public let showUnitListPrice: Double?
    /// Displayed net price per unit.
    public let showUnitNetPrice: Double?
    /// Displayed extended net price for all units.
    public let showExtendedNetPrice: Double?
    /// Displayed extended list price.
    public let showExtendedListPrice: Double?
    /// Displayed discount amount per unit.
    public let showUnitDiscountAmount: Double?
    /// Displayed total discount across all units.
    public let showExtendedDiscountAmount: Double?
    /// Displayed total extended taxes.
    public let showExtendedTaxes: Double?
    /// Displayed tax percentage.
    public let showTaxPercent: Double?
    /// Per-unit list price if this item is a subscription.
    public let subscriptionUnitListPrice: Double?
    /// Extended net price for the subscription.
    public let subscriptionExtendedNetPrice: Double?
    /// Discount amount per subscription unit.
    public let subscriptionUnitDiscountAmount: Double?
    /// Tax mode for the subscription (NET or GROSS).
    public let subscriptionTaxMode: String?
    /// Raw list price per unit in base currency.
    public let unitListPrice: Double?
    /// Net price per unit in base currency.
    public let unitNetPrice: Double?
    /// Discount amount per unit in base currency.
    public let unitDiscountAmount: Double?
    /// Extended list price for all units.
    public let extendedListPrice: Double?
    /// Extended net price for all units.
    public let extendedNetPrice: Double?
    /// Extended total discount across all units.
    public let extendedDiscountAmount: Double?
    /// Per-unit list price with tax included.
    public let withTaxUnitListPrice: Double?
    /// Per-unit net price with tax included.
    public let withTaxUnitNetPrice: Double?
    /// Discount per unit, tax included.
    public let withTaxUnitDiscountAmount: Double?
    /// Extended list price with tax included.
    public let withTaxExtendedListPrice: Double?
    /// Extended net price with tax included.
    public let withTaxExtendedNetPrice: Double?
    /// Extended discount amount with tax included.
    public let withTaxExtendedDiscountAmount: Double?
    /// List price per unit without tax.
    public let withoutTaxUnitListPrice: Double?
    /// Net price per unit without tax.
    public let withoutTaxUnitNetPrice: Double?
    /// Discount per unit without tax.
    public let withoutTaxUnitDiscountAmount: Double?
    /// Extended list price without tax.
    public let withoutTaxExtendedListPrice: Double?
    /// Extended net price without tax.
    public let withoutTaxExtendedNetPrice: Double?
    /// Extended discount amount without tax.
    public let withoutTaxExtendedDiscountAmount: Double?
    /// Percentage discount applied to this item.
    public let discountPercent: Double?
    /// Product discount per unit, tax included.
    public let withTaxUnitProductDiscount: Double?
    /// Extended product discount with tax.
    public let withTaxExtendedProductDiscount: Double?
    /// Product discount per unit without tax.
    public let withoutTaxUnitProductDiscount: Double?
    /// Extended product discount without tax.
    public let withoutTaxExtendedProductDiscount: Double?
    /// Discount percent specific to the product.
    public let productDiscountPercent: Double?
    /// Rounded net unit price without tax.
    public let roundedWithoutTaxUnitNetPrice: Double?
    /// Rounded extended net price without tax.
    public let roundedWithoutTaxExtendedNetPrice: Double?
    /// Rounded extended taxes.
    public let roundedExtendedTaxes: Double?
    /// Rounded net price with tax included.
    public let roundedWithTaxExtendedNetPrice: Double?
    /// Tax per unit.
    public let unitTaxes: Double?
    /// Extended total taxes.
    public let extendedTaxes: Double?
    /// Tax percentage.
    public let taxPercent: Double?
    /// Source or original list price.
    public let sourceListPrice: Double?
    /// Currency code used by the source price.
    public let sourceCurrency: String?
    /// Unique identifier for this price line.
    public let lineNumber: String?
    /// Withholding amount in base currency.
    public let withholdingAmount: Double?
    /// Withholding amount in USD, if different.
    public let withholdingAmountUsd: Double?
    /// Array of pricing rules applied.
    public let rules: [ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItemRulesItem]?
    /// Final tax mode determined by the plan.
    public let effectiveTaxMode: String?
    /// Indicates if date limits were enforced.
    public let dateLimitsEnabled: Bool?
    /// Array of discount tier objects for this plan.
    public let discountTiers: [ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItemDiscountTiersItem]?
    /// Discounts applied at the plan level.
    public let discounts: [DiscountApplied]?
    /// Extended net price (store currency) with tax.
    public let withTaxStoreCurrencyExtendedNetPrice: Double?
    /// Extended net price in USD with tax.
    public let withTaxUsdExtendedNetPrice: Double?
    /// Code representing the tax classification.
    public let taxCode: String?
    /// Format or category of tax (e.g., "DIGITAL_ONLY").
    public let taxFormat: String?
    /// Renewal policy for the pricing plan (e.g., "auto").
    public let pricingPlanRenew: String?
    /// Indicates if a custom price was used.
    public let customPrice: Bool?
    /// Indicates if the trial period is paid.
    public let paidTrial: Bool?
    /// Whether payment is required for the plan.
    public let paymentRequired: Bool?
    /// Indicates if reactivation is allowed.
    public let reactivationEnabled: Bool?
    /// Days before a reactivation link expires.
    public let reactivationExpirationDays: Int?
    /// Per-unit amount exempted from tax.
    public let taxExemptedUnitAmount: Double?
    /// Extended total amount exempted from tax.
    public let taxExemptedExtendedAmount: Double?
    /// Net price per unit when not tax-exempt.
    public let withoutTaxExemptionUnitNetPrice: Double?
    /// List price per unit when not tax-exempt.
    public let withoutTaxExemptionUnitListPrice: Double?
    /// Quantity used in pricing calculations.
    public let quantity: Int?
    /// Path for applying the discount, if any.
    public let discountPath: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        path: String? = nil,
        showUnitListPrice: Double? = nil,
        showUnitNetPrice: Double? = nil,
        showExtendedNetPrice: Double? = nil,
        showExtendedListPrice: Double? = nil,
        showUnitDiscountAmount: Double? = nil,
        showExtendedDiscountAmount: Double? = nil,
        showExtendedTaxes: Double? = nil,
        showTaxPercent: Double? = nil,
        subscriptionUnitListPrice: Double? = nil,
        subscriptionExtendedNetPrice: Double? = nil,
        subscriptionUnitDiscountAmount: Double? = nil,
        subscriptionTaxMode: String? = nil,
        unitListPrice: Double? = nil,
        unitNetPrice: Double? = nil,
        unitDiscountAmount: Double? = nil,
        extendedListPrice: Double? = nil,
        extendedNetPrice: Double? = nil,
        extendedDiscountAmount: Double? = nil,
        withTaxUnitListPrice: Double? = nil,
        withTaxUnitNetPrice: Double? = nil,
        withTaxUnitDiscountAmount: Double? = nil,
        withTaxExtendedListPrice: Double? = nil,
        withTaxExtendedNetPrice: Double? = nil,
        withTaxExtendedDiscountAmount: Double? = nil,
        withoutTaxUnitListPrice: Double? = nil,
        withoutTaxUnitNetPrice: Double? = nil,
        withoutTaxUnitDiscountAmount: Double? = nil,
        withoutTaxExtendedListPrice: Double? = nil,
        withoutTaxExtendedNetPrice: Double? = nil,
        withoutTaxExtendedDiscountAmount: Double? = nil,
        discountPercent: Double? = nil,
        withTaxUnitProductDiscount: Double? = nil,
        withTaxExtendedProductDiscount: Double? = nil,
        withoutTaxUnitProductDiscount: Double? = nil,
        withoutTaxExtendedProductDiscount: Double? = nil,
        productDiscountPercent: Double? = nil,
        roundedWithoutTaxUnitNetPrice: Double? = nil,
        roundedWithoutTaxExtendedNetPrice: Double? = nil,
        roundedExtendedTaxes: Double? = nil,
        roundedWithTaxExtendedNetPrice: Double? = nil,
        unitTaxes: Double? = nil,
        extendedTaxes: Double? = nil,
        taxPercent: Double? = nil,
        sourceListPrice: Double? = nil,
        sourceCurrency: String? = nil,
        lineNumber: String? = nil,
        withholdingAmount: Double? = nil,
        withholdingAmountUsd: Double? = nil,
        rules: [ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItemRulesItem]? = nil,
        effectiveTaxMode: String? = nil,
        dateLimitsEnabled: Bool? = nil,
        discountTiers: [ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItemDiscountTiersItem]? = nil,
        discounts: [DiscountApplied]? = nil,
        withTaxStoreCurrencyExtendedNetPrice: Double? = nil,
        withTaxUsdExtendedNetPrice: Double? = nil,
        taxCode: String? = nil,
        taxFormat: String? = nil,
        pricingPlanRenew: String? = nil,
        customPrice: Bool? = nil,
        paidTrial: Bool? = nil,
        paymentRequired: Bool? = nil,
        reactivationEnabled: Bool? = nil,
        reactivationExpirationDays: Int? = nil,
        taxExemptedUnitAmount: Double? = nil,
        taxExemptedExtendedAmount: Double? = nil,
        withoutTaxExemptionUnitNetPrice: Double? = nil,
        withoutTaxExemptionUnitListPrice: Double? = nil,
        quantity: Int? = nil,
        discountPath: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.path = path
        self.showUnitListPrice = showUnitListPrice
        self.showUnitNetPrice = showUnitNetPrice
        self.showExtendedNetPrice = showExtendedNetPrice
        self.showExtendedListPrice = showExtendedListPrice
        self.showUnitDiscountAmount = showUnitDiscountAmount
        self.showExtendedDiscountAmount = showExtendedDiscountAmount
        self.showExtendedTaxes = showExtendedTaxes
        self.showTaxPercent = showTaxPercent
        self.subscriptionUnitListPrice = subscriptionUnitListPrice
        self.subscriptionExtendedNetPrice = subscriptionExtendedNetPrice
        self.subscriptionUnitDiscountAmount = subscriptionUnitDiscountAmount
        self.subscriptionTaxMode = subscriptionTaxMode
        self.unitListPrice = unitListPrice
        self.unitNetPrice = unitNetPrice
        self.unitDiscountAmount = unitDiscountAmount
        self.extendedListPrice = extendedListPrice
        self.extendedNetPrice = extendedNetPrice
        self.extendedDiscountAmount = extendedDiscountAmount
        self.withTaxUnitListPrice = withTaxUnitListPrice
        self.withTaxUnitNetPrice = withTaxUnitNetPrice
        self.withTaxUnitDiscountAmount = withTaxUnitDiscountAmount
        self.withTaxExtendedListPrice = withTaxExtendedListPrice
        self.withTaxExtendedNetPrice = withTaxExtendedNetPrice
        self.withTaxExtendedDiscountAmount = withTaxExtendedDiscountAmount
        self.withoutTaxUnitListPrice = withoutTaxUnitListPrice
        self.withoutTaxUnitNetPrice = withoutTaxUnitNetPrice
        self.withoutTaxUnitDiscountAmount = withoutTaxUnitDiscountAmount
        self.withoutTaxExtendedListPrice = withoutTaxExtendedListPrice
        self.withoutTaxExtendedNetPrice = withoutTaxExtendedNetPrice
        self.withoutTaxExtendedDiscountAmount = withoutTaxExtendedDiscountAmount
        self.discountPercent = discountPercent
        self.withTaxUnitProductDiscount = withTaxUnitProductDiscount
        self.withTaxExtendedProductDiscount = withTaxExtendedProductDiscount
        self.withoutTaxUnitProductDiscount = withoutTaxUnitProductDiscount
        self.withoutTaxExtendedProductDiscount = withoutTaxExtendedProductDiscount
        self.productDiscountPercent = productDiscountPercent
        self.roundedWithoutTaxUnitNetPrice = roundedWithoutTaxUnitNetPrice
        self.roundedWithoutTaxExtendedNetPrice = roundedWithoutTaxExtendedNetPrice
        self.roundedExtendedTaxes = roundedExtendedTaxes
        self.roundedWithTaxExtendedNetPrice = roundedWithTaxExtendedNetPrice
        self.unitTaxes = unitTaxes
        self.extendedTaxes = extendedTaxes
        self.taxPercent = taxPercent
        self.sourceListPrice = sourceListPrice
        self.sourceCurrency = sourceCurrency
        self.lineNumber = lineNumber
        self.withholdingAmount = withholdingAmount
        self.withholdingAmountUsd = withholdingAmountUsd
        self.rules = rules
        self.effectiveTaxMode = effectiveTaxMode
        self.dateLimitsEnabled = dateLimitsEnabled
        self.discountTiers = discountTiers
        self.discounts = discounts
        self.withTaxStoreCurrencyExtendedNetPrice = withTaxStoreCurrencyExtendedNetPrice
        self.withTaxUsdExtendedNetPrice = withTaxUsdExtendedNetPrice
        self.taxCode = taxCode
        self.taxFormat = taxFormat
        self.pricingPlanRenew = pricingPlanRenew
        self.customPrice = customPrice
        self.paidTrial = paidTrial
        self.paymentRequired = paymentRequired
        self.reactivationEnabled = reactivationEnabled
        self.reactivationExpirationDays = reactivationExpirationDays
        self.taxExemptedUnitAmount = taxExemptedUnitAmount
        self.taxExemptedExtendedAmount = taxExemptedExtendedAmount
        self.withoutTaxExemptionUnitNetPrice = withoutTaxExemptionUnitNetPrice
        self.withoutTaxExemptionUnitListPrice = withoutTaxExemptionUnitListPrice
        self.quantity = quantity
        self.discountPath = discountPath
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.path = try container.decodeIfPresent(String.self, forKey: .path)
        self.showUnitListPrice = try container.decodeIfPresent(Double.self, forKey: .showUnitListPrice)
        self.showUnitNetPrice = try container.decodeIfPresent(Double.self, forKey: .showUnitNetPrice)
        self.showExtendedNetPrice = try container.decodeIfPresent(Double.self, forKey: .showExtendedNetPrice)
        self.showExtendedListPrice = try container.decodeIfPresent(Double.self, forKey: .showExtendedListPrice)
        self.showUnitDiscountAmount = try container.decodeIfPresent(Double.self, forKey: .showUnitDiscountAmount)
        self.showExtendedDiscountAmount = try container.decodeIfPresent(Double.self, forKey: .showExtendedDiscountAmount)
        self.showExtendedTaxes = try container.decodeIfPresent(Double.self, forKey: .showExtendedTaxes)
        self.showTaxPercent = try container.decodeIfPresent(Double.self, forKey: .showTaxPercent)
        self.subscriptionUnitListPrice = try container.decodeIfPresent(Double.self, forKey: .subscriptionUnitListPrice)
        self.subscriptionExtendedNetPrice = try container.decodeIfPresent(Double.self, forKey: .subscriptionExtendedNetPrice)
        self.subscriptionUnitDiscountAmount = try container.decodeIfPresent(Double.self, forKey: .subscriptionUnitDiscountAmount)
        self.subscriptionTaxMode = try container.decodeIfPresent(String.self, forKey: .subscriptionTaxMode)
        self.unitListPrice = try container.decodeIfPresent(Double.self, forKey: .unitListPrice)
        self.unitNetPrice = try container.decodeIfPresent(Double.self, forKey: .unitNetPrice)
        self.unitDiscountAmount = try container.decodeIfPresent(Double.self, forKey: .unitDiscountAmount)
        self.extendedListPrice = try container.decodeIfPresent(Double.self, forKey: .extendedListPrice)
        self.extendedNetPrice = try container.decodeIfPresent(Double.self, forKey: .extendedNetPrice)
        self.extendedDiscountAmount = try container.decodeIfPresent(Double.self, forKey: .extendedDiscountAmount)
        self.withTaxUnitListPrice = try container.decodeIfPresent(Double.self, forKey: .withTaxUnitListPrice)
        self.withTaxUnitNetPrice = try container.decodeIfPresent(Double.self, forKey: .withTaxUnitNetPrice)
        self.withTaxUnitDiscountAmount = try container.decodeIfPresent(Double.self, forKey: .withTaxUnitDiscountAmount)
        self.withTaxExtendedListPrice = try container.decodeIfPresent(Double.self, forKey: .withTaxExtendedListPrice)
        self.withTaxExtendedNetPrice = try container.decodeIfPresent(Double.self, forKey: .withTaxExtendedNetPrice)
        self.withTaxExtendedDiscountAmount = try container.decodeIfPresent(Double.self, forKey: .withTaxExtendedDiscountAmount)
        self.withoutTaxUnitListPrice = try container.decodeIfPresent(Double.self, forKey: .withoutTaxUnitListPrice)
        self.withoutTaxUnitNetPrice = try container.decodeIfPresent(Double.self, forKey: .withoutTaxUnitNetPrice)
        self.withoutTaxUnitDiscountAmount = try container.decodeIfPresent(Double.self, forKey: .withoutTaxUnitDiscountAmount)
        self.withoutTaxExtendedListPrice = try container.decodeIfPresent(Double.self, forKey: .withoutTaxExtendedListPrice)
        self.withoutTaxExtendedNetPrice = try container.decodeIfPresent(Double.self, forKey: .withoutTaxExtendedNetPrice)
        self.withoutTaxExtendedDiscountAmount = try container.decodeIfPresent(Double.self, forKey: .withoutTaxExtendedDiscountAmount)
        self.discountPercent = try container.decodeIfPresent(Double.self, forKey: .discountPercent)
        self.withTaxUnitProductDiscount = try container.decodeIfPresent(Double.self, forKey: .withTaxUnitProductDiscount)
        self.withTaxExtendedProductDiscount = try container.decodeIfPresent(Double.self, forKey: .withTaxExtendedProductDiscount)
        self.withoutTaxUnitProductDiscount = try container.decodeIfPresent(Double.self, forKey: .withoutTaxUnitProductDiscount)
        self.withoutTaxExtendedProductDiscount = try container.decodeIfPresent(Double.self, forKey: .withoutTaxExtendedProductDiscount)
        self.productDiscountPercent = try container.decodeIfPresent(Double.self, forKey: .productDiscountPercent)
        self.roundedWithoutTaxUnitNetPrice = try container.decodeIfPresent(Double.self, forKey: .roundedWithoutTaxUnitNetPrice)
        self.roundedWithoutTaxExtendedNetPrice = try container.decodeIfPresent(Double.self, forKey: .roundedWithoutTaxExtendedNetPrice)
        self.roundedExtendedTaxes = try container.decodeIfPresent(Double.self, forKey: .roundedExtendedTaxes)
        self.roundedWithTaxExtendedNetPrice = try container.decodeIfPresent(Double.self, forKey: .roundedWithTaxExtendedNetPrice)
        self.unitTaxes = try container.decodeIfPresent(Double.self, forKey: .unitTaxes)
        self.extendedTaxes = try container.decodeIfPresent(Double.self, forKey: .extendedTaxes)
        self.taxPercent = try container.decodeIfPresent(Double.self, forKey: .taxPercent)
        self.sourceListPrice = try container.decodeIfPresent(Double.self, forKey: .sourceListPrice)
        self.sourceCurrency = try container.decodeIfPresent(String.self, forKey: .sourceCurrency)
        self.lineNumber = try container.decodeIfPresent(String.self, forKey: .lineNumber)
        self.withholdingAmount = try container.decodeIfPresent(Double.self, forKey: .withholdingAmount)
        self.withholdingAmountUsd = try container.decodeIfPresent(Double.self, forKey: .withholdingAmountUsd)
        self.rules = try container.decodeIfPresent([ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItemRulesItem].self, forKey: .rules)
        self.effectiveTaxMode = try container.decodeIfPresent(String.self, forKey: .effectiveTaxMode)
        self.dateLimitsEnabled = try container.decodeIfPresent(Bool.self, forKey: .dateLimitsEnabled)
        self.discountTiers = try container.decodeIfPresent([ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItemDiscountTiersItem].self, forKey: .discountTiers)
        self.discounts = try container.decodeIfPresent([DiscountApplied].self, forKey: .discounts)
        self.withTaxStoreCurrencyExtendedNetPrice = try container.decodeIfPresent(Double.self, forKey: .withTaxStoreCurrencyExtendedNetPrice)
        self.withTaxUsdExtendedNetPrice = try container.decodeIfPresent(Double.self, forKey: .withTaxUsdExtendedNetPrice)
        self.taxCode = try container.decodeIfPresent(String.self, forKey: .taxCode)
        self.taxFormat = try container.decodeIfPresent(String.self, forKey: .taxFormat)
        self.pricingPlanRenew = try container.decodeIfPresent(String.self, forKey: .pricingPlanRenew)
        self.customPrice = try container.decodeIfPresent(Bool.self, forKey: .customPrice)
        self.paidTrial = try container.decodeIfPresent(Bool.self, forKey: .paidTrial)
        self.paymentRequired = try container.decodeIfPresent(Bool.self, forKey: .paymentRequired)
        self.reactivationEnabled = try container.decodeIfPresent(Bool.self, forKey: .reactivationEnabled)
        self.reactivationExpirationDays = try container.decodeIfPresent(Int.self, forKey: .reactivationExpirationDays)
        self.taxExemptedUnitAmount = try container.decodeIfPresent(Double.self, forKey: .taxExemptedUnitAmount)
        self.taxExemptedExtendedAmount = try container.decodeIfPresent(Double.self, forKey: .taxExemptedExtendedAmount)
        self.withoutTaxExemptionUnitNetPrice = try container.decodeIfPresent(Double.self, forKey: .withoutTaxExemptionUnitNetPrice)
        self.withoutTaxExemptionUnitListPrice = try container.decodeIfPresent(Double.self, forKey: .withoutTaxExemptionUnitListPrice)
        self.quantity = try container.decodeIfPresent(Int.self, forKey: .quantity)
        self.discountPath = try container.decodeIfPresent(String.self, forKey: .discountPath)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.path, forKey: .path)
        try container.encodeIfPresent(self.showUnitListPrice, forKey: .showUnitListPrice)
        try container.encodeIfPresent(self.showUnitNetPrice, forKey: .showUnitNetPrice)
        try container.encodeIfPresent(self.showExtendedNetPrice, forKey: .showExtendedNetPrice)
        try container.encodeIfPresent(self.showExtendedListPrice, forKey: .showExtendedListPrice)
        try container.encodeIfPresent(self.showUnitDiscountAmount, forKey: .showUnitDiscountAmount)
        try container.encodeIfPresent(self.showExtendedDiscountAmount, forKey: .showExtendedDiscountAmount)
        try container.encodeIfPresent(self.showExtendedTaxes, forKey: .showExtendedTaxes)
        try container.encodeIfPresent(self.showTaxPercent, forKey: .showTaxPercent)
        try container.encodeIfPresent(self.subscriptionUnitListPrice, forKey: .subscriptionUnitListPrice)
        try container.encodeIfPresent(self.subscriptionExtendedNetPrice, forKey: .subscriptionExtendedNetPrice)
        try container.encodeIfPresent(self.subscriptionUnitDiscountAmount, forKey: .subscriptionUnitDiscountAmount)
        try container.encodeIfPresent(self.subscriptionTaxMode, forKey: .subscriptionTaxMode)
        try container.encodeIfPresent(self.unitListPrice, forKey: .unitListPrice)
        try container.encodeIfPresent(self.unitNetPrice, forKey: .unitNetPrice)
        try container.encodeIfPresent(self.unitDiscountAmount, forKey: .unitDiscountAmount)
        try container.encodeIfPresent(self.extendedListPrice, forKey: .extendedListPrice)
        try container.encodeIfPresent(self.extendedNetPrice, forKey: .extendedNetPrice)
        try container.encodeIfPresent(self.extendedDiscountAmount, forKey: .extendedDiscountAmount)
        try container.encodeIfPresent(self.withTaxUnitListPrice, forKey: .withTaxUnitListPrice)
        try container.encodeIfPresent(self.withTaxUnitNetPrice, forKey: .withTaxUnitNetPrice)
        try container.encodeIfPresent(self.withTaxUnitDiscountAmount, forKey: .withTaxUnitDiscountAmount)
        try container.encodeIfPresent(self.withTaxExtendedListPrice, forKey: .withTaxExtendedListPrice)
        try container.encodeIfPresent(self.withTaxExtendedNetPrice, forKey: .withTaxExtendedNetPrice)
        try container.encodeIfPresent(self.withTaxExtendedDiscountAmount, forKey: .withTaxExtendedDiscountAmount)
        try container.encodeIfPresent(self.withoutTaxUnitListPrice, forKey: .withoutTaxUnitListPrice)
        try container.encodeIfPresent(self.withoutTaxUnitNetPrice, forKey: .withoutTaxUnitNetPrice)
        try container.encodeIfPresent(self.withoutTaxUnitDiscountAmount, forKey: .withoutTaxUnitDiscountAmount)
        try container.encodeIfPresent(self.withoutTaxExtendedListPrice, forKey: .withoutTaxExtendedListPrice)
        try container.encodeIfPresent(self.withoutTaxExtendedNetPrice, forKey: .withoutTaxExtendedNetPrice)
        try container.encodeIfPresent(self.withoutTaxExtendedDiscountAmount, forKey: .withoutTaxExtendedDiscountAmount)
        try container.encodeIfPresent(self.discountPercent, forKey: .discountPercent)
        try container.encodeIfPresent(self.withTaxUnitProductDiscount, forKey: .withTaxUnitProductDiscount)
        try container.encodeIfPresent(self.withTaxExtendedProductDiscount, forKey: .withTaxExtendedProductDiscount)
        try container.encodeIfPresent(self.withoutTaxUnitProductDiscount, forKey: .withoutTaxUnitProductDiscount)
        try container.encodeIfPresent(self.withoutTaxExtendedProductDiscount, forKey: .withoutTaxExtendedProductDiscount)
        try container.encodeIfPresent(self.productDiscountPercent, forKey: .productDiscountPercent)
        try container.encodeIfPresent(self.roundedWithoutTaxUnitNetPrice, forKey: .roundedWithoutTaxUnitNetPrice)
        try container.encodeIfPresent(self.roundedWithoutTaxExtendedNetPrice, forKey: .roundedWithoutTaxExtendedNetPrice)
        try container.encodeIfPresent(self.roundedExtendedTaxes, forKey: .roundedExtendedTaxes)
        try container.encodeIfPresent(self.roundedWithTaxExtendedNetPrice, forKey: .roundedWithTaxExtendedNetPrice)
        try container.encodeIfPresent(self.unitTaxes, forKey: .unitTaxes)
        try container.encodeIfPresent(self.extendedTaxes, forKey: .extendedTaxes)
        try container.encodeIfPresent(self.taxPercent, forKey: .taxPercent)
        try container.encodeIfPresent(self.sourceListPrice, forKey: .sourceListPrice)
        try container.encodeIfPresent(self.sourceCurrency, forKey: .sourceCurrency)
        try container.encodeIfPresent(self.lineNumber, forKey: .lineNumber)
        try container.encodeIfPresent(self.withholdingAmount, forKey: .withholdingAmount)
        try container.encodeIfPresent(self.withholdingAmountUsd, forKey: .withholdingAmountUsd)
        try container.encodeIfPresent(self.rules, forKey: .rules)
        try container.encodeIfPresent(self.effectiveTaxMode, forKey: .effectiveTaxMode)
        try container.encodeIfPresent(self.dateLimitsEnabled, forKey: .dateLimitsEnabled)
        try container.encodeIfPresent(self.discountTiers, forKey: .discountTiers)
        try container.encodeIfPresent(self.discounts, forKey: .discounts)
        try container.encodeIfPresent(self.withTaxStoreCurrencyExtendedNetPrice, forKey: .withTaxStoreCurrencyExtendedNetPrice)
        try container.encodeIfPresent(self.withTaxUsdExtendedNetPrice, forKey: .withTaxUsdExtendedNetPrice)
        try container.encodeIfPresent(self.taxCode, forKey: .taxCode)
        try container.encodeIfPresent(self.taxFormat, forKey: .taxFormat)
        try container.encodeIfPresent(self.pricingPlanRenew, forKey: .pricingPlanRenew)
        try container.encodeIfPresent(self.customPrice, forKey: .customPrice)
        try container.encodeIfPresent(self.paidTrial, forKey: .paidTrial)
        try container.encodeIfPresent(self.paymentRequired, forKey: .paymentRequired)
        try container.encodeIfPresent(self.reactivationEnabled, forKey: .reactivationEnabled)
        try container.encodeIfPresent(self.reactivationExpirationDays, forKey: .reactivationExpirationDays)
        try container.encodeIfPresent(self.taxExemptedUnitAmount, forKey: .taxExemptedUnitAmount)
        try container.encodeIfPresent(self.taxExemptedExtendedAmount, forKey: .taxExemptedExtendedAmount)
        try container.encodeIfPresent(self.withoutTaxExemptionUnitNetPrice, forKey: .withoutTaxExemptionUnitNetPrice)
        try container.encodeIfPresent(self.withoutTaxExemptionUnitListPrice, forKey: .withoutTaxExemptionUnitListPrice)
        try container.encodeIfPresent(self.quantity, forKey: .quantity)
        try container.encodeIfPresent(self.discountPath, forKey: .discountPath)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case path
        case showUnitListPrice
        case showUnitNetPrice
        case showExtendedNetPrice
        case showExtendedListPrice
        case showUnitDiscountAmount
        case showExtendedDiscountAmount
        case showExtendedTaxes
        case showTaxPercent
        case subscriptionUnitListPrice
        case subscriptionExtendedNetPrice
        case subscriptionUnitDiscountAmount
        case subscriptionTaxMode
        case unitListPrice
        case unitNetPrice
        case unitDiscountAmount
        case extendedListPrice
        case extendedNetPrice
        case extendedDiscountAmount
        case withTaxUnitListPrice
        case withTaxUnitNetPrice
        case withTaxUnitDiscountAmount
        case withTaxExtendedListPrice
        case withTaxExtendedNetPrice
        case withTaxExtendedDiscountAmount
        case withoutTaxUnitListPrice
        case withoutTaxUnitNetPrice
        case withoutTaxUnitDiscountAmount
        case withoutTaxExtendedListPrice
        case withoutTaxExtendedNetPrice
        case withoutTaxExtendedDiscountAmount
        case discountPercent
        case withTaxUnitProductDiscount
        case withTaxExtendedProductDiscount
        case withoutTaxUnitProductDiscount
        case withoutTaxExtendedProductDiscount
        case productDiscountPercent
        case roundedWithoutTaxUnitNetPrice
        case roundedWithoutTaxExtendedNetPrice
        case roundedExtendedTaxes
        case roundedWithTaxExtendedNetPrice
        case unitTaxes
        case extendedTaxes
        case taxPercent
        case sourceListPrice
        case sourceCurrency
        case lineNumber
        case withholdingAmount
        case withholdingAmountUsd = "withholdingAmountUSD"
        case rules
        case effectiveTaxMode
        case dateLimitsEnabled
        case discountTiers
        case discounts
        case withTaxStoreCurrencyExtendedNetPrice
        case withTaxUsdExtendedNetPrice = "withTaxUSDExtendedNetPrice"
        case taxCode
        case taxFormat
        case pricingPlanRenew
        case customPrice
        case paidTrial
        case paymentRequired
        case reactivationEnabled
        case reactivationExpirationDays
        case taxExemptedUnitAmount
        case taxExemptedExtendedAmount
        case withoutTaxExemptionUnitNetPrice
        case withoutTaxExemptionUnitListPrice
        case quantity
        case discountPath
    }
}