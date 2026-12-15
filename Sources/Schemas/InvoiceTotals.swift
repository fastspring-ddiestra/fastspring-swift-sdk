import Foundation

/// Final calculated totals for the invoice.
public struct InvoiceTotals: Codable, Hashable, Sendable {
    /// Formatted string showing final total.
    public let payableTotalDisplay: String?
    /// Formatted string showing subtotal.
    public let subTotalDisplay: String?
    /// Formatted string showing total discounts.
    public let discountTotalDisplay: String?
    /// Formatted string showing total tax.
    public let taxTotalDisplay: String?
    /// Formatted string showing shipping total.
    public let shippingTotalDisplay: String?
    /// Reason for tax exemption if applicable.
    public let taxExemptionReason: String?
    /// Final amount due.
    public let payableTotal: Double?
    /// Subtotal amount before taxes and discounts.
    public let subTotal: Double?
    /// Total discounts applied.
    public let discountTotal: Double?
    /// Total tax amount.
    public let taxTotal: Double?
    /// Total fees added.
    public let feesTotal: Double?
    /// Shipping cost.
    public let shippingTotal: Double?
    /// Income total from this invoice.
    public let incomeTotal: Double?
    /// Fees deducted before payout.
    public let payoutFeesTotal: Double?
    /// Taxes deducted before payout.
    public let payoutTaxTotal: Double?
    /// Final payout total.
    public let payoutTotal: Double?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        payableTotalDisplay: String? = nil,
        subTotalDisplay: String? = nil,
        discountTotalDisplay: String? = nil,
        taxTotalDisplay: String? = nil,
        shippingTotalDisplay: String? = nil,
        taxExemptionReason: String? = nil,
        payableTotal: Double? = nil,
        subTotal: Double? = nil,
        discountTotal: Double? = nil,
        taxTotal: Double? = nil,
        feesTotal: Double? = nil,
        shippingTotal: Double? = nil,
        incomeTotal: Double? = nil,
        payoutFeesTotal: Double? = nil,
        payoutTaxTotal: Double? = nil,
        payoutTotal: Double? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.payableTotalDisplay = payableTotalDisplay
        self.subTotalDisplay = subTotalDisplay
        self.discountTotalDisplay = discountTotalDisplay
        self.taxTotalDisplay = taxTotalDisplay
        self.shippingTotalDisplay = shippingTotalDisplay
        self.taxExemptionReason = taxExemptionReason
        self.payableTotal = payableTotal
        self.subTotal = subTotal
        self.discountTotal = discountTotal
        self.taxTotal = taxTotal
        self.feesTotal = feesTotal
        self.shippingTotal = shippingTotal
        self.incomeTotal = incomeTotal
        self.payoutFeesTotal = payoutFeesTotal
        self.payoutTaxTotal = payoutTaxTotal
        self.payoutTotal = payoutTotal
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.payableTotalDisplay = try container.decodeIfPresent(String.self, forKey: .payableTotalDisplay)
        self.subTotalDisplay = try container.decodeIfPresent(String.self, forKey: .subTotalDisplay)
        self.discountTotalDisplay = try container.decodeIfPresent(String.self, forKey: .discountTotalDisplay)
        self.taxTotalDisplay = try container.decodeIfPresent(String.self, forKey: .taxTotalDisplay)
        self.shippingTotalDisplay = try container.decodeIfPresent(String.self, forKey: .shippingTotalDisplay)
        self.taxExemptionReason = try container.decodeIfPresent(String.self, forKey: .taxExemptionReason)
        self.payableTotal = try container.decodeIfPresent(Double.self, forKey: .payableTotal)
        self.subTotal = try container.decodeIfPresent(Double.self, forKey: .subTotal)
        self.discountTotal = try container.decodeIfPresent(Double.self, forKey: .discountTotal)
        self.taxTotal = try container.decodeIfPresent(Double.self, forKey: .taxTotal)
        self.feesTotal = try container.decodeIfPresent(Double.self, forKey: .feesTotal)
        self.shippingTotal = try container.decodeIfPresent(Double.self, forKey: .shippingTotal)
        self.incomeTotal = try container.decodeIfPresent(Double.self, forKey: .incomeTotal)
        self.payoutFeesTotal = try container.decodeIfPresent(Double.self, forKey: .payoutFeesTotal)
        self.payoutTaxTotal = try container.decodeIfPresent(Double.self, forKey: .payoutTaxTotal)
        self.payoutTotal = try container.decodeIfPresent(Double.self, forKey: .payoutTotal)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.payableTotalDisplay, forKey: .payableTotalDisplay)
        try container.encodeIfPresent(self.subTotalDisplay, forKey: .subTotalDisplay)
        try container.encodeIfPresent(self.discountTotalDisplay, forKey: .discountTotalDisplay)
        try container.encodeIfPresent(self.taxTotalDisplay, forKey: .taxTotalDisplay)
        try container.encodeIfPresent(self.shippingTotalDisplay, forKey: .shippingTotalDisplay)
        try container.encodeIfPresent(self.taxExemptionReason, forKey: .taxExemptionReason)
        try container.encodeIfPresent(self.payableTotal, forKey: .payableTotal)
        try container.encodeIfPresent(self.subTotal, forKey: .subTotal)
        try container.encodeIfPresent(self.discountTotal, forKey: .discountTotal)
        try container.encodeIfPresent(self.taxTotal, forKey: .taxTotal)
        try container.encodeIfPresent(self.feesTotal, forKey: .feesTotal)
        try container.encodeIfPresent(self.shippingTotal, forKey: .shippingTotal)
        try container.encodeIfPresent(self.incomeTotal, forKey: .incomeTotal)
        try container.encodeIfPresent(self.payoutFeesTotal, forKey: .payoutFeesTotal)
        try container.encodeIfPresent(self.payoutTaxTotal, forKey: .payoutTaxTotal)
        try container.encodeIfPresent(self.payoutTotal, forKey: .payoutTotal)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case payableTotalDisplay
        case subTotalDisplay
        case discountTotalDisplay
        case taxTotalDisplay
        case shippingTotalDisplay
        case taxExemptionReason
        case payableTotal
        case subTotal
        case discountTotal
        case taxTotal
        case feesTotal
        case shippingTotal
        case incomeTotal
        case payoutFeesTotal
        case payoutTaxTotal
        case payoutTotal
    }
}