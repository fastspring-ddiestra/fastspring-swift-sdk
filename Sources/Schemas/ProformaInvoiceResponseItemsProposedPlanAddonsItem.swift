import Foundation

public struct ProformaInvoiceResponseItemsProposedPlanAddonsItem: Codable, Hashable, Sendable {
    /// Display name of the add-on.
    public let display: String?
    /// Product code of the add-on.
    public let product: String?
    /// Price of the add-on.
    public let price: Double?
    /// Price display of the add-on.
    public let priceDisplay: String?
    /// Discount on the add-on.
    public let discount: Double?
    /// Discount display of the add-on.
    public let discountDisplay: String?
    /// List of discounts applied to the add-on.
    public let discounts: [DiscountAddOn]?
    /// Quantity of the add-on.
    public let quantity: Int?
    /// Subtotal amount of the add-on.
    public let subtotal: Double?
    /// Subtotal display amount of the add-on.
    public let subtotalDisplay: String?
    /// Tax amount of the add-on.
    public let tax: Double?
    /// Tax display amount of the add-on.
    public let taxDisplay: String?
    /// Total amount of the add-on.
    public let total: Double?
    /// Total display amount of the add-on.
    public let totalDisplay: String?
    /// Tax percentage of the add-on.
    public let taxPercent: Double?
    /// Tax percentage display of the add-on.
    public let taxPercentDisplay: String?
    /// Prorated item charge amount.
    public let proratedItemCharge: Double?
    /// Prorated item charge display amount.
    public let proratedItemChargeDisplay: String?
    /// Prorated item credit amount.
    public let proratedItemCredit: Double?
    /// Prorated item credit display amount.
    public let proratedItemCreditDisplay: String?
    /// Prorated item subtotal amount.
    public let proratedItemSubtotal: Double?
    /// Prorated item subtotal display amount.
    public let proratedItemSubtotalDisplay: String?
    /// Prorated item tax amount.
    public let proratedItemTax: Double?
    /// Prorated item tax display amount.
    public let proratedItemTaxDisplay: String?
    /// Prorated item total amount.
    public let proratedItemTotal: Double?
    /// Prorated item total display amount.
    public let proratedItemTotalDisplay: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        display: String? = nil,
        product: String? = nil,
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
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.display = display
        self.product = product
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
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.display = try container.decodeIfPresent(String.self, forKey: .display)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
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
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.display, forKey: .display)
        try container.encodeIfPresent(self.product, forKey: .product)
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
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case display
        case product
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
    }
}