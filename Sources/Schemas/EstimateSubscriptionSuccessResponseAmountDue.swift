import Foundation

/// Details of the amount due for the proration.
public struct EstimateSubscriptionSuccessResponseAmountDue: Codable, Hashable, Sendable {
    /// Subtotal amount for the proration.
    public let prorationSubtotal: Float?
    /// Human-readable format of the proration subtotal.
    public let prorationSubtotalDisplay: String?
    /// Tax amount for the proration.
    public let prorationTax: Float?
    /// Human-readable format of the proration tax.
    public let prorationTaxDisplay: String?
    /// Total amount due for the proration.
    public let totalAmountDue: Float?
    /// Human-readable format of the total amount due.
    public let totalAmountDueDisplay: String?
    /// Date of the next charge in epoch milliseconds.
    public let nextChargeDate: Int64?
    /// Human-readable format of the next charge date.
    public let nextChargeDateDisplay: String?
    /// ISO 8601 format of the next charge date.
    public let nextChargeDateDisplayIso8601: String?
    /// Amount of the next charge.
    public let nextChargeAmount: Float?
    /// Human-readable format of the next charge amount.
    public let nextChargeAmountDisplay: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        prorationSubtotal: Float? = nil,
        prorationSubtotalDisplay: String? = nil,
        prorationTax: Float? = nil,
        prorationTaxDisplay: String? = nil,
        totalAmountDue: Float? = nil,
        totalAmountDueDisplay: String? = nil,
        nextChargeDate: Int64? = nil,
        nextChargeDateDisplay: String? = nil,
        nextChargeDateDisplayIso8601: String? = nil,
        nextChargeAmount: Float? = nil,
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
        self.prorationSubtotal = try container.decodeIfPresent(Float.self, forKey: .prorationSubtotal)
        self.prorationSubtotalDisplay = try container.decodeIfPresent(String.self, forKey: .prorationSubtotalDisplay)
        self.prorationTax = try container.decodeIfPresent(Float.self, forKey: .prorationTax)
        self.prorationTaxDisplay = try container.decodeIfPresent(String.self, forKey: .prorationTaxDisplay)
        self.totalAmountDue = try container.decodeIfPresent(Float.self, forKey: .totalAmountDue)
        self.totalAmountDueDisplay = try container.decodeIfPresent(String.self, forKey: .totalAmountDueDisplay)
        self.nextChargeDate = try container.decodeIfPresent(Int64.self, forKey: .nextChargeDate)
        self.nextChargeDateDisplay = try container.decodeIfPresent(String.self, forKey: .nextChargeDateDisplay)
        self.nextChargeDateDisplayIso8601 = try container.decodeIfPresent(String.self, forKey: .nextChargeDateDisplayIso8601)
        self.nextChargeAmount = try container.decodeIfPresent(Float.self, forKey: .nextChargeAmount)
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