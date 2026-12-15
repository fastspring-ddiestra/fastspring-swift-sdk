import Foundation

/// Summary of amounts due.
public struct AmountDue: Codable, Hashable, Sendable {
    /// Subtotal of proration amounts.
    public let prorationSubtotal: Double?
    /// Formatted proration subtotal.
    public let prorationSubtotalDisplay: String?
    /// Tax on proration amounts.
    public let prorationTax: Double?
    /// Formatted proration tax.
    public let prorationTaxDisplay: String?
    /// Total amount due now.
    public let totalAmountDue: Double?
    /// Formatted total amount due.
    public let totalAmountDueDisplay: String?
    /// Timestamp of the next charge.
    public let nextChargeDate: Int64?
    /// Display string for next charge date.
    public let nextChargeDateDisplay: String?
    /// ISO8601 string for next charge date.
    public let nextChargeDateDisplayIso8601: String?
    /// Amount of the next charge.
    public let nextChargeAmount: Double?
    /// Formatted amount of the next charge.
    public let nextChargeAmountDisplay: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        prorationSubtotal: Double? = nil,
        prorationSubtotalDisplay: String? = nil,
        prorationTax: Double? = nil,
        prorationTaxDisplay: String? = nil,
        totalAmountDue: Double? = nil,
        totalAmountDueDisplay: String? = nil,
        nextChargeDate: Int64? = nil,
        nextChargeDateDisplay: String? = nil,
        nextChargeDateDisplayIso8601: String? = nil,
        nextChargeAmount: Double? = nil,
        nextChargeAmountDisplay: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.prorationSubtotal = prorationSubtotal
        self.prorationSubtotalDisplay = prorationSubtotalDisplay
        self.prorationTax = prorationTax
        self.prorationTaxDisplay = prorationTaxDisplay
        self.totalAmountDue = totalAmountDue
        self.totalAmountDueDisplay = totalAmountDueDisplay
        self.nextChargeDate = nextChargeDate
        self.nextChargeDateDisplay = nextChargeDateDisplay
        self.nextChargeDateDisplayIso8601 = nextChargeDateDisplayIso8601
        self.nextChargeAmount = nextChargeAmount
        self.nextChargeAmountDisplay = nextChargeAmountDisplay
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.prorationSubtotal = try container.decodeIfPresent(Double.self, forKey: .prorationSubtotal)
        self.prorationSubtotalDisplay = try container.decodeIfPresent(String.self, forKey: .prorationSubtotalDisplay)
        self.prorationTax = try container.decodeIfPresent(Double.self, forKey: .prorationTax)
        self.prorationTaxDisplay = try container.decodeIfPresent(String.self, forKey: .prorationTaxDisplay)
        self.totalAmountDue = try container.decodeIfPresent(Double.self, forKey: .totalAmountDue)
        self.totalAmountDueDisplay = try container.decodeIfPresent(String.self, forKey: .totalAmountDueDisplay)
        self.nextChargeDate = try container.decodeIfPresent(Int64.self, forKey: .nextChargeDate)
        self.nextChargeDateDisplay = try container.decodeIfPresent(String.self, forKey: .nextChargeDateDisplay)
        self.nextChargeDateDisplayIso8601 = try container.decodeIfPresent(String.self, forKey: .nextChargeDateDisplayIso8601)
        self.nextChargeAmount = try container.decodeIfPresent(Double.self, forKey: .nextChargeAmount)
        self.nextChargeAmountDisplay = try container.decodeIfPresent(String.self, forKey: .nextChargeAmountDisplay)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.prorationSubtotal, forKey: .prorationSubtotal)
        try container.encodeIfPresent(self.prorationSubtotalDisplay, forKey: .prorationSubtotalDisplay)
        try container.encodeIfPresent(self.prorationTax, forKey: .prorationTax)
        try container.encodeIfPresent(self.prorationTaxDisplay, forKey: .prorationTaxDisplay)
        try container.encodeIfPresent(self.totalAmountDue, forKey: .totalAmountDue)
        try container.encodeIfPresent(self.totalAmountDueDisplay, forKey: .totalAmountDueDisplay)
        try container.encodeIfPresent(self.nextChargeDate, forKey: .nextChargeDate)
        try container.encodeIfPresent(self.nextChargeDateDisplay, forKey: .nextChargeDateDisplay)
        try container.encodeIfPresent(self.nextChargeDateDisplayIso8601, forKey: .nextChargeDateDisplayIso8601)
        try container.encodeIfPresent(self.nextChargeAmount, forKey: .nextChargeAmount)
        try container.encodeIfPresent(self.nextChargeAmountDisplay, forKey: .nextChargeAmountDisplay)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case prorationSubtotal
        case prorationSubtotalDisplay
        case prorationTax
        case prorationTaxDisplay
        case totalAmountDue
        case totalAmountDueDisplay
        case nextChargeDate
        case nextChargeDateDisplay
        case nextChargeDateDisplayIso8601 = "nextChargeDateDisplayISO8601"
        case nextChargeAmount
        case nextChargeAmountDisplay
    }
}