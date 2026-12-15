import Foundation

/// Proposed plan details.
public struct ProformaInvoiceResponseItemsProposedPlan: Codable, Hashable, Sendable {
    /// Display name of the proposed plan.
    public let display: String?
    /// Product code of the proposed plan.
    public let product: String?
    /// Billing frequency of the proposed plan.
    public let billingFrequency: String?
    /// Price of the proposed plan.
    public let price: Double?
    /// Price display of the proposed plan.
    public let priceDisplay: String?
    /// Discount on the proposed plan.
    public let discount: Double?
    /// Discount display on the proposed plan.
    public let discountDisplay: String?
    /// List of discounts applied to the proposed plan.
    public let discounts: [DiscountAddOn]?
    /// Quantity of the proposed plan.
    public let quantity: Int?
    /// Subtotal amount of the proposed plan.
    public let subtotal: Double?
    /// Subtotal display amount of the proposed plan.
    public let subtotalDisplay: String?
    /// Tax amount of the proposed plan.
    public let tax: Double?
    /// Tax display amount of the proposed plan.
    public let taxDisplay: String?
    /// Total amount of the proposed plan.
    public let total: Double?
    /// Total display amount of the proposed plan.
    public let totalDisplay: String?
    /// Tax percentage of the proposed plan.
    public let taxPercent: Double?
    /// Tax percentage display of the proposed plan.
    public let taxPercentDisplay: String?
    /// Start date of the period in epoch milliseconds.
    public let periodStartDate: Int64?
    /// Start date of the period in human-readable format.
    public let periodStartDateDisplay: String?
    /// Start date of the period in ISO 8601 format.
    public let periodStartDateDisplayIso8601: String?
    /// End date of the period in epoch milliseconds.
    public let periodEndDate: Int64?
    /// End date of the period in human-readable format.
    public let periodEndDateDisplay: String?
    /// End date of the period in ISO 8601 format.
    public let periodEndDateDisplayIso8601: String?
    /// Number of utilized proration days.
    public let prorationUtilizedDays: Nullable<Int>?
    /// Number of remaining proration days.
    public let prorationRemainingDays: Nullable<Int>?
    /// Total number of proration days.
    public let prorationTotalDays: Nullable<Int>?
    /// Prorated item charge amount.
    public let proratedItemCharge: Nullable<Double>?
    /// Prorated item charge display amount.
    public let proratedItemChargeDisplay: Nullable<String>?
    /// Prorated item credit amount.
    public let proratedItemCredit: Nullable<Double>?
    /// Prorated item credit display amount.
    public let proratedItemCreditDisplay: Nullable<String>?
    /// Prorated item subtotal amount.
    public let proratedItemSubtotal: Nullable<Double>?
    /// Prorated item subtotal display amount.
    public let proratedItemSubtotalDisplay: Nullable<String>?
    /// Prorated item tax amount.
    public let proratedItemTax: Nullable<Double>?
    /// Prorated item tax display amount.
    public let proratedItemTaxDisplay: Nullable<String>?
    /// Prorated item total amount.
    public let proratedItemTotal: Nullable<Double>?
    /// Prorated item total display amount.
    public let proratedItemTotalDisplay: Nullable<String>?
    /// List of add-ons.
    public let addons: [ProformaInvoiceResponseItemsProposedPlanAddonsItem]?
    /// Subtotal amount of the subscription.
    public let subscriptionSubtotal: Double?
    /// Subtotal display amount of the subscription.
    public let subscriptionSubtotalDisplay: String?
    /// Tax amount of the subscription.
    public let subscriptionTax: Double?
    /// Tax display amount of the subscription.
    public let subscriptionTaxDisplay: String?
    /// Total amount of the subscription.
    public let subscriptionTotal: Double?
    /// Total display amount of the subscription.
    public let subscriptionTotalDisplay: String?
    /// Prorated charge amount of the subscription.
    public let subscriptionProratedCharge: Nullable<Double>?
    /// Prorated charge display amount of the subscription.
    public let subscriptionProratedChargeDisplay: Nullable<String>?
    /// Prorated credit amount of the subscription.
    public let subscriptionProratedCredit: Double?
    /// Prorated credit display amount of the subscription.
    public let subscriptionProratedCreditDisplay: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        display: String? = nil,
        product: String? = nil,
        billingFrequency: String? = nil,
        price: Double? = nil,
        priceDisplay: String? = nil,
        discount: Double? = nil,
        discountDisplay: String? = nil,
        discounts: [DiscountAddOn]? = nil,
        quantity: Int? = nil,
        subtotal: Double? = nil,
        subtotalDisplay: String? = nil,
        tax: Double? = nil,
        taxDisplay: String? = nil,
        total: Double? = nil,
        totalDisplay: String? = nil,
        taxPercent: Double? = nil,
        taxPercentDisplay: String? = nil,
        periodStartDate: Int64? = nil,
        periodStartDateDisplay: String? = nil,
        periodStartDateDisplayIso8601: String? = nil,
        periodEndDate: Int64? = nil,
        periodEndDateDisplay: String? = nil,
        periodEndDateDisplayIso8601: String? = nil,
        prorationUtilizedDays: Nullable<Int>? = nil,
        prorationRemainingDays: Nullable<Int>? = nil,
        prorationTotalDays: Nullable<Int>? = nil,
        proratedItemCharge: Nullable<Double>? = nil,
        proratedItemChargeDisplay: Nullable<String>? = nil,
        proratedItemCredit: Nullable<Double>? = nil,
        proratedItemCreditDisplay: Nullable<String>? = nil,
        proratedItemSubtotal: Nullable<Double>? = nil,
        proratedItemSubtotalDisplay: Nullable<String>? = nil,
        proratedItemTax: Nullable<Double>? = nil,
        proratedItemTaxDisplay: Nullable<String>? = nil,
        proratedItemTotal: Nullable<Double>? = nil,
        proratedItemTotalDisplay: Nullable<String>? = nil,
        addons: [ProformaInvoiceResponseItemsProposedPlanAddonsItem]? = nil,
        subscriptionSubtotal: Double? = nil,
        subscriptionSubtotalDisplay: String? = nil,
        subscriptionTax: Double? = nil,
        subscriptionTaxDisplay: String? = nil,
        subscriptionTotal: Double? = nil,
        subscriptionTotalDisplay: String? = nil,
        subscriptionProratedCharge: Nullable<Double>? = nil,
        subscriptionProratedChargeDisplay: Nullable<String>? = nil,
        subscriptionProratedCredit: Double? = nil,
        subscriptionProratedCreditDisplay: String? = nil,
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
        self.prorationUtilizedDays = prorationUtilizedDays
        self.prorationRemainingDays = prorationRemainingDays
        self.prorationTotalDays = prorationTotalDays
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
        self.subscriptionProratedCredit = subscriptionProratedCredit
        self.subscriptionProratedCreditDisplay = subscriptionProratedCreditDisplay
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.display = try container.decodeIfPresent(String.self, forKey: .display)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.billingFrequency = try container.decodeIfPresent(String.self, forKey: .billingFrequency)
        self.price = try container.decodeIfPresent(Double.self, forKey: .price)
        self.priceDisplay = try container.decodeIfPresent(String.self, forKey: .priceDisplay)
        self.discount = try container.decodeIfPresent(Double.self, forKey: .discount)
        self.discountDisplay = try container.decodeIfPresent(String.self, forKey: .discountDisplay)
        self.discounts = try container.decodeIfPresent([DiscountAddOn].self, forKey: .discounts)
        self.quantity = try container.decodeIfPresent(Int.self, forKey: .quantity)
        self.subtotal = try container.decodeIfPresent(Double.self, forKey: .subtotal)
        self.subtotalDisplay = try container.decodeIfPresent(String.self, forKey: .subtotalDisplay)
        self.tax = try container.decodeIfPresent(Double.self, forKey: .tax)
        self.taxDisplay = try container.decodeIfPresent(String.self, forKey: .taxDisplay)
        self.total = try container.decodeIfPresent(Double.self, forKey: .total)
        self.totalDisplay = try container.decodeIfPresent(String.self, forKey: .totalDisplay)
        self.taxPercent = try container.decodeIfPresent(Double.self, forKey: .taxPercent)
        self.taxPercentDisplay = try container.decodeIfPresent(String.self, forKey: .taxPercentDisplay)
        self.periodStartDate = try container.decodeIfPresent(Int64.self, forKey: .periodStartDate)
        self.periodStartDateDisplay = try container.decodeIfPresent(String.self, forKey: .periodStartDateDisplay)
        self.periodStartDateDisplayIso8601 = try container.decodeIfPresent(String.self, forKey: .periodStartDateDisplayIso8601)
        self.periodEndDate = try container.decodeIfPresent(Int64.self, forKey: .periodEndDate)
        self.periodEndDateDisplay = try container.decodeIfPresent(String.self, forKey: .periodEndDateDisplay)
        self.periodEndDateDisplayIso8601 = try container.decodeIfPresent(String.self, forKey: .periodEndDateDisplayIso8601)
        self.prorationUtilizedDays = try container.decodeNullableIfPresent(Int.self, forKey: .prorationUtilizedDays)
        self.prorationRemainingDays = try container.decodeNullableIfPresent(Int.self, forKey: .prorationRemainingDays)
        self.prorationTotalDays = try container.decodeNullableIfPresent(Int.self, forKey: .prorationTotalDays)
        self.proratedItemCharge = try container.decodeNullableIfPresent(Double.self, forKey: .proratedItemCharge)
        self.proratedItemChargeDisplay = try container.decodeNullableIfPresent(String.self, forKey: .proratedItemChargeDisplay)
        self.proratedItemCredit = try container.decodeNullableIfPresent(Double.self, forKey: .proratedItemCredit)
        self.proratedItemCreditDisplay = try container.decodeNullableIfPresent(String.self, forKey: .proratedItemCreditDisplay)
        self.proratedItemSubtotal = try container.decodeNullableIfPresent(Double.self, forKey: .proratedItemSubtotal)
        self.proratedItemSubtotalDisplay = try container.decodeNullableIfPresent(String.self, forKey: .proratedItemSubtotalDisplay)
        self.proratedItemTax = try container.decodeNullableIfPresent(Double.self, forKey: .proratedItemTax)
        self.proratedItemTaxDisplay = try container.decodeNullableIfPresent(String.self, forKey: .proratedItemTaxDisplay)
        self.proratedItemTotal = try container.decodeNullableIfPresent(Double.self, forKey: .proratedItemTotal)
        self.proratedItemTotalDisplay = try container.decodeNullableIfPresent(String.self, forKey: .proratedItemTotalDisplay)
        self.addons = try container.decodeIfPresent([ProformaInvoiceResponseItemsProposedPlanAddonsItem].self, forKey: .addons)
        self.subscriptionSubtotal = try container.decodeIfPresent(Double.self, forKey: .subscriptionSubtotal)
        self.subscriptionSubtotalDisplay = try container.decodeIfPresent(String.self, forKey: .subscriptionSubtotalDisplay)
        self.subscriptionTax = try container.decodeIfPresent(Double.self, forKey: .subscriptionTax)
        self.subscriptionTaxDisplay = try container.decodeIfPresent(String.self, forKey: .subscriptionTaxDisplay)
        self.subscriptionTotal = try container.decodeIfPresent(Double.self, forKey: .subscriptionTotal)
        self.subscriptionTotalDisplay = try container.decodeIfPresent(String.self, forKey: .subscriptionTotalDisplay)
        self.subscriptionProratedCharge = try container.decodeNullableIfPresent(Double.self, forKey: .subscriptionProratedCharge)
        self.subscriptionProratedChargeDisplay = try container.decodeNullableIfPresent(String.self, forKey: .subscriptionProratedChargeDisplay)
        self.subscriptionProratedCredit = try container.decodeIfPresent(Double.self, forKey: .subscriptionProratedCredit)
        self.subscriptionProratedCreditDisplay = try container.decodeIfPresent(String.self, forKey: .subscriptionProratedCreditDisplay)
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
        try container.encodeNullableIfPresent(self.prorationUtilizedDays, forKey: .prorationUtilizedDays)
        try container.encodeNullableIfPresent(self.prorationRemainingDays, forKey: .prorationRemainingDays)
        try container.encodeNullableIfPresent(self.prorationTotalDays, forKey: .prorationTotalDays)
        try container.encodeNullableIfPresent(self.proratedItemCharge, forKey: .proratedItemCharge)
        try container.encodeNullableIfPresent(self.proratedItemChargeDisplay, forKey: .proratedItemChargeDisplay)
        try container.encodeNullableIfPresent(self.proratedItemCredit, forKey: .proratedItemCredit)
        try container.encodeNullableIfPresent(self.proratedItemCreditDisplay, forKey: .proratedItemCreditDisplay)
        try container.encodeNullableIfPresent(self.proratedItemSubtotal, forKey: .proratedItemSubtotal)
        try container.encodeNullableIfPresent(self.proratedItemSubtotalDisplay, forKey: .proratedItemSubtotalDisplay)
        try container.encodeNullableIfPresent(self.proratedItemTax, forKey: .proratedItemTax)
        try container.encodeNullableIfPresent(self.proratedItemTaxDisplay, forKey: .proratedItemTaxDisplay)
        try container.encodeNullableIfPresent(self.proratedItemTotal, forKey: .proratedItemTotal)
        try container.encodeNullableIfPresent(self.proratedItemTotalDisplay, forKey: .proratedItemTotalDisplay)
        try container.encodeIfPresent(self.addons, forKey: .addons)
        try container.encodeIfPresent(self.subscriptionSubtotal, forKey: .subscriptionSubtotal)
        try container.encodeIfPresent(self.subscriptionSubtotalDisplay, forKey: .subscriptionSubtotalDisplay)
        try container.encodeIfPresent(self.subscriptionTax, forKey: .subscriptionTax)
        try container.encodeIfPresent(self.subscriptionTaxDisplay, forKey: .subscriptionTaxDisplay)
        try container.encodeIfPresent(self.subscriptionTotal, forKey: .subscriptionTotal)
        try container.encodeIfPresent(self.subscriptionTotalDisplay, forKey: .subscriptionTotalDisplay)
        try container.encodeNullableIfPresent(self.subscriptionProratedCharge, forKey: .subscriptionProratedCharge)
        try container.encodeNullableIfPresent(self.subscriptionProratedChargeDisplay, forKey: .subscriptionProratedChargeDisplay)
        try container.encodeIfPresent(self.subscriptionProratedCredit, forKey: .subscriptionProratedCredit)
        try container.encodeIfPresent(self.subscriptionProratedCreditDisplay, forKey: .subscriptionProratedCreditDisplay)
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
        case prorationUtilizedDays
        case prorationRemainingDays
        case prorationTotalDays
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
        case subscriptionProratedCredit
        case subscriptionProratedCreditDisplay
    }
}