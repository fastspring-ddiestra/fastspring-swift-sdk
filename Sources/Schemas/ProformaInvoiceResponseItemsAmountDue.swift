import Foundation

/// Details of the amount due.
public struct ProformaInvoiceResponseItemsAmountDue: Codable, Hashable, Sendable {
    /// Proration subtotal amount.
    public let prorationSubtotal: Nullable<Double>?
    /// Proration subtotal display amount.
    public let prorationSubtotalDisplay: Nullable<String>?
    /// Proration tax amount.
    public let prorationTax: Nullable<Double>?
    /// Proration tax display amount.
    public let prorationTaxDisplay: Nullable<String>?
    /// Total amount due.
    public let totalAmountDue: Nullable<Double>?
    /// Total amount due display.
    public let totalAmountDueDisplay: Nullable<String>?
    /// Next charge date in epoch milliseconds.
    public let nextChargeDate: Int64?
    /// Next charge date in human-readable format.
    public let nextChargeDateDisplay: String?
    /// Next charge date in ISO 8601 format.
    public let nextChargeDateDisplayIso8601: String?
    /// Next charge amount.
    public let nextChargeAmount: Double?
    /// Next charge amount display.
    public let nextChargeAmountDisplay: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        prorationSubtotal: Nullable<Double>? = nil,
        prorationSubtotalDisplay: Nullable<String>? = nil,
        prorationTax: Nullable<Double>? = nil,
        prorationTaxDisplay: Nullable<String>? = nil,
        totalAmountDue: Nullable<Double>? = nil,
        totalAmountDueDisplay: Nullable<String>? = nil,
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
        self.prorationSubtotal = try container.decodeNullableIfPresent(Double.self, forKey: .prorationSubtotal)
        self.prorationSubtotalDisplay = try container.decodeNullableIfPresent(String.self, forKey: .prorationSubtotalDisplay)
        self.prorationTax = try container.decodeNullableIfPresent(Double.self, forKey: .prorationTax)
        self.prorationTaxDisplay = try container.decodeNullableIfPresent(String.self, forKey: .prorationTaxDisplay)
        self.totalAmountDue = try container.decodeNullableIfPresent(Double.self, forKey: .totalAmountDue)
        self.totalAmountDueDisplay = try container.decodeNullableIfPresent(String.self, forKey: .totalAmountDueDisplay)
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
        try container.encodeNullableIfPresent(self.prorationSubtotal, forKey: .prorationSubtotal)
        try container.encodeNullableIfPresent(self.prorationSubtotalDisplay, forKey: .prorationSubtotalDisplay)
        try container.encodeNullableIfPresent(self.prorationTax, forKey: .prorationTax)
        try container.encodeNullableIfPresent(self.prorationTaxDisplay, forKey: .prorationTaxDisplay)
        try container.encodeNullableIfPresent(self.totalAmountDue, forKey: .totalAmountDue)
        try container.encodeNullableIfPresent(self.totalAmountDueDisplay, forKey: .totalAmountDueDisplay)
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