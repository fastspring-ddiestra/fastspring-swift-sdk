import Foundation

/// Snapshot of the pricing plan for estimation.
public struct PlanSnapshot: Codable, Hashable, Sendable {
    /// Display name of the product/plan.
    public let display: String?
    /// Product path ID.
    public let product: String?
    /// Frequency of the billing cycle.
    public let billingFrequency: String?
    /// Unit price of the product.
    public let price: Double?
    /// Formatted unit price.
    public let priceDisplay: String?
    /// Discount amount applied.
    public let discount: Double?
    /// Formatted discount amount.
    public let discountDisplay: String?
    /// Quantity of the product.
    public let quantity: Int?
    /// Subtotal before tax.
    public let subtotal: Double?
    /// Formatted subtotal.
    public let subtotalDisplay: String?
    /// Tax amount.
    public let tax: Double?
    /// Formatted tax amount.
    public let taxDisplay: String?
    /// Total amount including tax.
    public let total: Double?
    /// Formatted total amount.
    public let totalDisplay: String?
    /// Tax percentage applied.
    public let taxPercent: Double?
    /// Formatted tax percentage.
    public let taxPercentDisplay: String?
    /// Timestamp of plan period start.
    public let periodStartDate: Int64?
    /// Display string for period start.
    public let periodStartDateDisplay: String?
    /// ISO8601 string for period start.
    public let periodStartDateDisplayIso8601: String?
    /// Timestamp of plan period end.
    public let periodEndDate: Int64?
    /// Display string for period end.
    public let periodEndDateDisplay: String?
    /// ISO8601 string for period end.
    public let periodEndDateDisplayIso8601: String?
    /// Number of days utilized in the proration.
    public let prorationUtilizedDays: Int?
    /// Number of days remaining in the proration.
    public let prorationRemainingDays: Int?
    /// Total days in the proration period.
    public let prorationTotalDays: Int?
    /// Charge amount for the prorated period.
    public let proratedItemCharge: Double?
    /// Formatted prorated charge.
    public let proratedItemChargeDisplay: String?
    /// Credit amount for the prorated period.
    public let proratedItemCredit: Double?
    /// Formatted prorated credit.
    public let proratedItemCreditDisplay: String?
    /// Subtotal of proration adjustments.
    public let proratedItemSubtotal: Double?
    /// Formatted proration subtotal.
    public let proratedItemSubtotalDisplay: String?
    /// Tax on the prorated amount.
    public let proratedItemTax: Double?
    /// Formatted proration tax.
    public let proratedItemTaxDisplay: String?
    /// Total prorated amount.
    public let proratedItemTotal: Double?
    /// Formatted total prorated amount.
    public let proratedItemTotalDisplay: String?
    /// List of add-ons included in the plan.
    public let addons: [AddonSnapshot]?
    /// Subscription subtotal.
    public let subscriptionSubtotal: Double?
    /// Formatted subscription subtotal.
    public let subscriptionSubtotalDisplay: String?
    /// Subscription tax.
    public let subscriptionTax: Double?
    /// Formatted subscription tax.
    public let subscriptionTaxDisplay: String?
    /// Subscription total.
    public let subscriptionTotal: Double?
    /// Formatted subscription total.
    public let subscriptionTotalDisplay: String?
    /// Credit amount for subscription proration.
    public let subscriptionProratedCredit: Double?
    /// Formatted credit amount.
    public let subscriptionProratedCreditDisplay: String?
    /// Charge amount for subscription proration.
    public let subscriptionProratedCharge: Double?
    /// Formatted charge amount.
    public let subscriptionProratedChargeDisplay: String?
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
        prorationUtilizedDays: Int? = nil,
        prorationRemainingDays: Int? = nil,
        prorationTotalDays: Int? = nil,
        proratedItemCharge: Double? = nil,
        proratedItemChargeDisplay: String? = nil,
        proratedItemCredit: Double? = nil,
        proratedItemCreditDisplay: String? = nil,
        proratedItemSubtotal: Double? = nil,
        proratedItemSubtotalDisplay: String? = nil,
        proratedItemTax: Double? = nil,
        proratedItemTaxDisplay: String? = nil,
        proratedItemTotal: Double? = nil,
        proratedItemTotalDisplay: String? = nil,
        addons: [AddonSnapshot]? = nil,
        subscriptionSubtotal: Double? = nil,
        subscriptionSubtotalDisplay: String? = nil,
        subscriptionTax: Double? = nil,
        subscriptionTaxDisplay: String? = nil,
        subscriptionTotal: Double? = nil,
        subscriptionTotalDisplay: String? = nil,
        subscriptionProratedCredit: Double? = nil,
        subscriptionProratedCreditDisplay: String? = nil,
        subscriptionProratedCharge: Double? = nil,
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
        self.subscriptionProratedCredit = subscriptionProratedCredit
        self.subscriptionProratedCreditDisplay = subscriptionProratedCreditDisplay
        self.subscriptionProratedCharge = subscriptionProratedCharge
        self.subscriptionProratedChargeDisplay = subscriptionProratedChargeDisplay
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
        self.prorationUtilizedDays = try container.decodeIfPresent(Int.self, forKey: .prorationUtilizedDays)
        self.prorationRemainingDays = try container.decodeIfPresent(Int.self, forKey: .prorationRemainingDays)
        self.prorationTotalDays = try container.decodeIfPresent(Int.self, forKey: .prorationTotalDays)
        self.proratedItemCharge = try container.decodeIfPresent(Double.self, forKey: .proratedItemCharge)
        self.proratedItemChargeDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemChargeDisplay)
        self.proratedItemCredit = try container.decodeIfPresent(Double.self, forKey: .proratedItemCredit)
        self.proratedItemCreditDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemCreditDisplay)
        self.proratedItemSubtotal = try container.decodeIfPresent(Double.self, forKey: .proratedItemSubtotal)
        self.proratedItemSubtotalDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemSubtotalDisplay)
        self.proratedItemTax = try container.decodeIfPresent(Double.self, forKey: .proratedItemTax)
        self.proratedItemTaxDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemTaxDisplay)
        self.proratedItemTotal = try container.decodeIfPresent(Double.self, forKey: .proratedItemTotal)
        self.proratedItemTotalDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemTotalDisplay)
        self.addons = try container.decodeIfPresent([AddonSnapshot].self, forKey: .addons)
        self.subscriptionSubtotal = try container.decodeIfPresent(Double.self, forKey: .subscriptionSubtotal)
        self.subscriptionSubtotalDisplay = try container.decodeIfPresent(String.self, forKey: .subscriptionSubtotalDisplay)
        self.subscriptionTax = try container.decodeIfPresent(Double.self, forKey: .subscriptionTax)
        self.subscriptionTaxDisplay = try container.decodeIfPresent(String.self, forKey: .subscriptionTaxDisplay)
        self.subscriptionTotal = try container.decodeIfPresent(Double.self, forKey: .subscriptionTotal)
        self.subscriptionTotalDisplay = try container.decodeIfPresent(String.self, forKey: .subscriptionTotalDisplay)
        self.subscriptionProratedCredit = try container.decodeIfPresent(Double.self, forKey: .subscriptionProratedCredit)
        self.subscriptionProratedCreditDisplay = try container.decodeIfPresent(String.self, forKey: .subscriptionProratedCreditDisplay)
        self.subscriptionProratedCharge = try container.decodeIfPresent(Double.self, forKey: .subscriptionProratedCharge)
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
        try container.encodeIfPresent(self.prorationUtilizedDays, forKey: .prorationUtilizedDays)
        try container.encodeIfPresent(self.prorationRemainingDays, forKey: .prorationRemainingDays)
        try container.encodeIfPresent(self.prorationTotalDays, forKey: .prorationTotalDays)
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
        try container.encodeIfPresent(self.subscriptionProratedCredit, forKey: .subscriptionProratedCredit)
        try container.encodeIfPresent(self.subscriptionProratedCreditDisplay, forKey: .subscriptionProratedCreditDisplay)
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
        case subscriptionProratedCredit
        case subscriptionProratedCreditDisplay
        case subscriptionProratedCharge
        case subscriptionProratedChargeDisplay
    }
}