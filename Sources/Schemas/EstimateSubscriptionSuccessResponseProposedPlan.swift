import Foundation

/// Details of the proposed subscription plan.
public struct EstimateSubscriptionSuccessResponseProposedPlan: Codable, Hashable, Sendable {
    /// Display name of the proposed plan.
    public let display: String?
    /// Product identifier of the proposed plan.
    public let product: String?
    /// Frequency of billing for the proposed plan.
    public let billingFrequency: String?
    /// Price of the proposed plan.
    public let price: Float?
    /// Human-readable format of the price.
    public let priceDisplay: String?
    /// Total discount applied to the proposed plan.
    public let discount: Float?
    /// Human-readable format of the discount.
    public let discountDisplay: String?
    /// Detailed discount information for the proposed plan.
    public let discounts: [DiscountAddOn]?
    /// Quantity of the proposed plan.
    public let quantity: Int?
    /// Subtotal amount for the proposed plan.
    public let subtotal: Float?
    /// Human-readable format of the subtotal.
    public let subtotalDisplay: String?
    /// Tax amount for the proposed plan.
    public let tax: Float?
    /// Human-readable format of the tax.
    public let taxDisplay: String?
    /// Total amount for the proposed plan.
    public let total: Float?
    /// Human-readable format of the total.
    public let totalDisplay: String?
    /// Tax percentage applied to the proposed plan.
    public let taxPercent: Float?
    /// Human-readable format of the tax percentage.
    public let taxPercentDisplay: String?
    /// Start date of the proposed plan period in epoch milliseconds.
    public let periodStartDate: Int64?
    /// Human-readable format of the start date.
    public let periodStartDateDisplay: String?
    /// ISO 8601 format of the start date.
    public let periodStartDateDisplayIso8601: String?
    /// End date of the proposed plan period in epoch milliseconds.
    public let periodEndDate: Int64?
    /// Human-readable format of the end date.
    public let periodEndDateDisplay: String?
    /// ISO 8601 format of the end date.
    public let periodEndDateDisplayIso8601: String?
    /// Prorated charge amount.
    public let proratedItemCharge: Float?
    /// Human-readable format of the prorated charge.
    public let proratedItemChargeDisplay: String?
    /// Prorated credit amount.
    public let proratedItemCredit: Float?
    /// Human-readable format of the prorated credit.
    public let proratedItemCreditDisplay: String?
    /// Subtotal amount for the prorated items.
    public let proratedItemSubtotal: Float?
    /// Human-readable format of the prorated subtotal.
    public let proratedItemSubtotalDisplay: String?
    /// Prorated tax amount.
    public let proratedItemTax: Float?
    /// Human-readable format of the prorated tax.
    public let proratedItemTaxDisplay: String?
    /// Total prorated amount.
    public let proratedItemTotal: Float?
    /// Human-readable format of the total prorated amount.
    public let proratedItemTotalDisplay: String?
    /// Add-ons included in the plan.
    public let addons: [EstimateSubscriptionSuccessResponseProposedPlanAddonsItem]?
    /// Subtotal amount for the proposed subscription.
    public let subscriptionSubtotal: Float?
    /// Human-readable format of the subscription subtotal.
    public let subscriptionSubtotalDisplay: String?
    /// Tax amount for the proposed subscription.
    public let subscriptionTax: Float?
    /// Human-readable format of the subscription tax.
    public let subscriptionTaxDisplay: String?
    /// Total amount for the proposed subscription.
    public let subscriptionTotal: Float?
    /// Human-readable format of the subscription total.
    public let subscriptionTotalDisplay: String?
    /// Prorated charge for the proposed subscription.
    public let subscriptionProratedCharge: Float?
    /// Human-readable format of the prorated charge.
    public let subscriptionProratedChargeDisplay: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        display: String? = nil,
        product: String? = nil,
        billingFrequency: String? = nil,
        price: Float? = nil,
        priceDisplay: String? = nil,
        discount: Float? = nil,
        discountDisplay: String? = nil,
        discounts: [DiscountAddOn]? = nil,
        quantity: Int? = nil,
        subtotal: Float? = nil,
        subtotalDisplay: String? = nil,
        tax: Float? = nil,
        taxDisplay: String? = nil,
        total: Float? = nil,
        totalDisplay: String? = nil,
        taxPercent: Float? = nil,
        taxPercentDisplay: String? = nil,
        periodStartDate: Int64? = nil,
        periodStartDateDisplay: String? = nil,
        periodStartDateDisplayIso8601: String? = nil,
        periodEndDate: Int64? = nil,
        periodEndDateDisplay: String? = nil,
        periodEndDateDisplayIso8601: String? = nil,
        proratedItemCharge: Float? = nil,
        proratedItemChargeDisplay: String? = nil,
        proratedItemCredit: Float? = nil,
        proratedItemCreditDisplay: String? = nil,
        proratedItemSubtotal: Float? = nil,
        proratedItemSubtotalDisplay: String? = nil,
        proratedItemTax: Float? = nil,
        proratedItemTaxDisplay: String? = nil,
        proratedItemTotal: Float? = nil,
        proratedItemTotalDisplay: String? = nil,
        addons: [EstimateSubscriptionSuccessResponseProposedPlanAddonsItem]? = nil,
        subscriptionSubtotal: Float? = nil,
        subscriptionSubtotalDisplay: String? = nil,
        subscriptionTax: Float? = nil,
        subscriptionTaxDisplay: String? = nil,
        subscriptionTotal: Float? = nil,
        subscriptionTotalDisplay: String? = nil,
        subscriptionProratedCharge: Float? = nil,
        subscriptionProratedChargeDisplay: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.display = display
        self.product = product
        self.billingFrequency = billingFrequency
        self.price = price
        self.priceDisplay = priceDisplay
        self.discount = discount
        self.discountDisplay = discountDisplay
        self.discounts = discounts
        self.quantity = quantity
        self.subtotal = subtotal
        self.subtotalDisplay = subtotalDisplay
        self.tax = tax
        self.taxDisplay = taxDisplay
        self.total = total
        self.totalDisplay = totalDisplay
        self.taxPercent = taxPercent
        self.taxPercentDisplay = taxPercentDisplay
        self.periodStartDate = periodStartDate
        self.periodStartDateDisplay = periodStartDateDisplay
        self.periodStartDateDisplayIso8601 = periodStartDateDisplayIso8601
        self.periodEndDate = periodEndDate
        self.periodEndDateDisplay = periodEndDateDisplay
        self.periodEndDateDisplayIso8601 = periodEndDateDisplayIso8601
        self.proratedItemCharge = proratedItemCharge
        self.proratedItemChargeDisplay = proratedItemChargeDisplay
        self.proratedItemCredit = proratedItemCredit
        self.proratedItemCreditDisplay = proratedItemCreditDisplay
        self.proratedItemSubtotal = proratedItemSubtotal
        self.proratedItemSubtotalDisplay = proratedItemSubtotalDisplay
        self.proratedItemTax = proratedItemTax
        self.proratedItemTaxDisplay = proratedItemTaxDisplay
        self.proratedItemTotal = proratedItemTotal
        self.proratedItemTotalDisplay = proratedItemTotalDisplay
        self.addons = addons
        self.subscriptionSubtotal = subscriptionSubtotal
        self.subscriptionSubtotalDisplay = subscriptionSubtotalDisplay
        self.subscriptionTax = subscriptionTax
        self.subscriptionTaxDisplay = subscriptionTaxDisplay
        self.subscriptionTotal = subscriptionTotal
        self.subscriptionTotalDisplay = subscriptionTotalDisplay
        self.subscriptionProratedCharge = subscriptionProratedCharge
        self.subscriptionProratedChargeDisplay = subscriptionProratedChargeDisplay
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.display = try container.decodeIfPresent(String.self, forKey: .display)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.billingFrequency = try container.decodeIfPresent(String.self, forKey: .billingFrequency)
        self.price = try container.decodeIfPresent(Float.self, forKey: .price)
        self.priceDisplay = try container.decodeIfPresent(String.self, forKey: .priceDisplay)
        self.discount = try container.decodeIfPresent(Float.self, forKey: .discount)
        self.discountDisplay = try container.decodeIfPresent(String.self, forKey: .discountDisplay)
        self.discounts = try container.decodeIfPresent([DiscountAddOn].self, forKey: .discounts)
        self.quantity = try container.decodeIfPresent(Int.self, forKey: .quantity)
        self.subtotal = try container.decodeIfPresent(Float.self, forKey: .subtotal)
        self.subtotalDisplay = try container.decodeIfPresent(String.self, forKey: .subtotalDisplay)
        self.tax = try container.decodeIfPresent(Float.self, forKey: .tax)
        self.taxDisplay = try container.decodeIfPresent(String.self, forKey: .taxDisplay)
        self.total = try container.decodeIfPresent(Float.self, forKey: .total)
        self.totalDisplay = try container.decodeIfPresent(String.self, forKey: .totalDisplay)
        self.taxPercent = try container.decodeIfPresent(Float.self, forKey: .taxPercent)
        self.taxPercentDisplay = try container.decodeIfPresent(String.self, forKey: .taxPercentDisplay)
        self.periodStartDate = try container.decodeIfPresent(Int64.self, forKey: .periodStartDate)
        self.periodStartDateDisplay = try container.decodeIfPresent(String.self, forKey: .periodStartDateDisplay)
        self.periodStartDateDisplayIso8601 = try container.decodeIfPresent(String.self, forKey: .periodStartDateDisplayIso8601)
        self.periodEndDate = try container.decodeIfPresent(Int64.self, forKey: .periodEndDate)
        self.periodEndDateDisplay = try container.decodeIfPresent(String.self, forKey: .periodEndDateDisplay)
        self.periodEndDateDisplayIso8601 = try container.decodeIfPresent(String.self, forKey: .periodEndDateDisplayIso8601)
        self.proratedItemCharge = try container.decodeIfPresent(Float.self, forKey: .proratedItemCharge)
        self.proratedItemChargeDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemChargeDisplay)
        self.proratedItemCredit = try container.decodeIfPresent(Float.self, forKey: .proratedItemCredit)
        self.proratedItemCreditDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemCreditDisplay)
        self.proratedItemSubtotal = try container.decodeIfPresent(Float.self, forKey: .proratedItemSubtotal)
        self.proratedItemSubtotalDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemSubtotalDisplay)
        self.proratedItemTax = try container.decodeIfPresent(Float.self, forKey: .proratedItemTax)
        self.proratedItemTaxDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemTaxDisplay)
        self.proratedItemTotal = try container.decodeIfPresent(Float.self, forKey: .proratedItemTotal)
        self.proratedItemTotalDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemTotalDisplay)
        self.addons = try container.decodeIfPresent([EstimateSubscriptionSuccessResponseProposedPlanAddonsItem].self, forKey: .addons)
        self.subscriptionSubtotal = try container.decodeIfPresent(Float.self, forKey: .subscriptionSubtotal)
        self.subscriptionSubtotalDisplay = try container.decodeIfPresent(String.self, forKey: .subscriptionSubtotalDisplay)
        self.subscriptionTax = try container.decodeIfPresent(Float.self, forKey: .subscriptionTax)
        self.subscriptionTaxDisplay = try container.decodeIfPresent(String.self, forKey: .subscriptionTaxDisplay)
        self.subscriptionTotal = try container.decodeIfPresent(Float.self, forKey: .subscriptionTotal)
        self.subscriptionTotalDisplay = try container.decodeIfPresent(String.self, forKey: .subscriptionTotalDisplay)
        self.subscriptionProratedCharge = try container.decodeIfPresent(Float.self, forKey: .subscriptionProratedCharge)
        self.subscriptionProratedChargeDisplay = try container.decodeIfPresent(String.self, forKey: .subscriptionProratedChargeDisplay)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.display, forKey: .display)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeIfPresent(self.billingFrequency, forKey: .billingFrequency)
        try container.encodeIfPresent(self.price, forKey: .price)
        try container.encodeIfPresent(self.priceDisplay, forKey: .priceDisplay)
        try container.encodeIfPresent(self.discount, forKey: .discount)
        try container.encodeIfPresent(self.discountDisplay, forKey: .discountDisplay)
        try container.encodeIfPresent(self.discounts, forKey: .discounts)
        try container.encodeIfPresent(self.quantity, forKey: .quantity)
        try container.encodeIfPresent(self.subtotal, forKey: .subtotal)
        try container.encodeIfPresent(self.subtotalDisplay, forKey: .subtotalDisplay)
        try container.encodeIfPresent(self.tax, forKey: .tax)
        try container.encodeIfPresent(self.taxDisplay, forKey: .taxDisplay)
        try container.encodeIfPresent(self.total, forKey: .total)
        try container.encodeIfPresent(self.totalDisplay, forKey: .totalDisplay)
        try container.encodeIfPresent(self.taxPercent, forKey: .taxPercent)
        try container.encodeIfPresent(self.taxPercentDisplay, forKey: .taxPercentDisplay)
        try container.encodeIfPresent(self.periodStartDate, forKey: .periodStartDate)
        try container.encodeIfPresent(self.periodStartDateDisplay, forKey: .periodStartDateDisplay)
        try container.encodeIfPresent(self.periodStartDateDisplayIso8601, forKey: .periodStartDateDisplayIso8601)
        try container.encodeIfPresent(self.periodEndDate, forKey: .periodEndDate)
        try container.encodeIfPresent(self.periodEndDateDisplay, forKey: .periodEndDateDisplay)
        try container.encodeIfPresent(self.periodEndDateDisplayIso8601, forKey: .periodEndDateDisplayIso8601)
        try container.encodeIfPresent(self.proratedItemCharge, forKey: .proratedItemCharge)
        try container.encodeIfPresent(self.proratedItemChargeDisplay, forKey: .proratedItemChargeDisplay)
        try container.encodeIfPresent(self.proratedItemCredit, forKey: .proratedItemCredit)
        try container.encodeIfPresent(self.proratedItemCreditDisplay, forKey: .proratedItemCreditDisplay)
        try container.encodeIfPresent(self.proratedItemSubtotal, forKey: .proratedItemSubtotal)
        try container.encodeIfPresent(self.proratedItemSubtotalDisplay, forKey: .proratedItemSubtotalDisplay)
        try container.encodeIfPresent(self.proratedItemTax, forKey: .proratedItemTax)
        try container.encodeIfPresent(self.proratedItemTaxDisplay, forKey: .proratedItemTaxDisplay)
        try container.encodeIfPresent(self.proratedItemTotal, forKey: .proratedItemTotal)
        try container.encodeIfPresent(self.proratedItemTotalDisplay, forKey: .proratedItemTotalDisplay)
        try container.encodeIfPresent(self.addons, forKey: .addons)
        try container.encodeIfPresent(self.subscriptionSubtotal, forKey: .subscriptionSubtotal)
        try container.encodeIfPresent(self.subscriptionSubtotalDisplay, forKey: .subscriptionSubtotalDisplay)
        try container.encodeIfPresent(self.subscriptionTax, forKey: .subscriptionTax)
        try container.encodeIfPresent(self.subscriptionTaxDisplay, forKey: .subscriptionTaxDisplay)
        try container.encodeIfPresent(self.subscriptionTotal, forKey: .subscriptionTotal)
        try container.encodeIfPresent(self.subscriptionTotalDisplay, forKey: .subscriptionTotalDisplay)
        try container.encodeIfPresent(self.subscriptionProratedCharge, forKey: .subscriptionProratedCharge)
        try container.encodeIfPresent(self.subscriptionProratedChargeDisplay, forKey: .subscriptionProratedChargeDisplay)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case display
        case product
        case billingFrequency
        case price
        case priceDisplay
        case discount
        case discountDisplay
        case discounts
        case quantity
        case subtotal
        case subtotalDisplay
        case tax
        case taxDisplay
        case total
        case totalDisplay
        case taxPercent
        case taxPercentDisplay
        case periodStartDate
        case periodStartDateDisplay
        case periodStartDateDisplayIso8601 = "periodStartDateDisplayISO8601"
        case periodEndDate
        case periodEndDateDisplay
        case periodEndDateDisplayIso8601 = "periodEndDateDisplayISO8601"
        case proratedItemCharge
        case proratedItemChargeDisplay
        case proratedItemCredit
        case proratedItemCreditDisplay
        case proratedItemSubtotal
        case proratedItemSubtotalDisplay
        case proratedItemTax
        case proratedItemTaxDisplay
        case proratedItemTotal
        case proratedItemTotalDisplay
        case addons
        case subscriptionSubtotal
        case subscriptionSubtotalDisplay
        case subscriptionTax
        case subscriptionTaxDisplay
        case subscriptionTotal
        case subscriptionTotalDisplay
        case subscriptionProratedCharge
        case subscriptionProratedChargeDisplay
    }
}