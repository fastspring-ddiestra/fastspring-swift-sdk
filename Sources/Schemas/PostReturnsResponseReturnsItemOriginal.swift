import Foundation

/// Original order details associated with the return.
public struct PostReturnsResponseReturnsItemOriginal: Codable, Hashable, Sendable {
    /// Unique identifier for the original order.
    public let id: String?
    /// Order identifier.
    public let order: String?
    /// Reference code for the original order.
    public let reference: String?
    /// Account identifier associated with the original order.
    public let account: String?
    /// Currency of the original order amount.
    public let currency: String?
    /// Currency in which the payout was made for the original order.
    public let payoutCurrency: String?
    /// Total amount of the original order.
    public let total: Double?
    /// Formatted display of the total amount of the original order.
    public let totalDisplay: String?
    /// Total amount in payout currency of the original order.
    public let totalInPayoutCurrency: Double?
    /// Formatted display of the total amount in payout currency of the original order.
    public let totalInPayoutCurrencyDisplay: String?
    /// Tax amount on the original order.
    public let tax: Double?
    /// Formatted display of the tax amount on the original order.
    public let taxDisplay: String?
    /// Tax amount in payout currency for the original order.
    public let taxInPayoutCurrency: Double?
    /// Formatted display of the tax amount in payout currency for the original order.
    public let taxInPayoutCurrencyDisplay: String?
    /// Subtotal amount of the original order.
    public let subtotal: Double?
    /// Formatted display of the subtotal amount of the original order.
    public let subtotalDisplay: String?
    /// Subtotal amount in payout currency of the original order.
    public let subtotalInPayoutCurrency: Double?
    /// Formatted display of the subtotal amount in payout currency of the original order.
    public let subtotalInPayoutCurrencyDisplay: String?
    /// List of notes associated with the original order.
    public let notes: [String]?
    /// Tags associated with the original order.
    public let tags: [String: String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        order: String? = nil,
        reference: String? = nil,
        account: String? = nil,
        currency: String? = nil,
        payoutCurrency: String? = nil,
        total: Double? = nil,
        totalDisplay: String? = nil,
        totalInPayoutCurrency: Double? = nil,
        totalInPayoutCurrencyDisplay: String? = nil,
        tax: Double? = nil,
        taxDisplay: String? = nil,
        taxInPayoutCurrency: Double? = nil,
        taxInPayoutCurrencyDisplay: String? = nil,
        subtotal: Double? = nil,
        subtotalDisplay: String? = nil,
        subtotalInPayoutCurrency: Double? = nil,
        subtotalInPayoutCurrencyDisplay: String? = nil,
        notes: [String]? = nil,
        tags: [String: String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.order = order
        self.reference = reference
        self.account = account
        self.currency = currency
        self.payoutCurrency = payoutCurrency
        self.total = total
        self.totalDisplay = totalDisplay
        self.totalInPayoutCurrency = totalInPayoutCurrency
        self.totalInPayoutCurrencyDisplay = totalInPayoutCurrencyDisplay
        self.tax = tax
        self.taxDisplay = taxDisplay
        self.taxInPayoutCurrency = taxInPayoutCurrency
        self.taxInPayoutCurrencyDisplay = taxInPayoutCurrencyDisplay
        self.subtotal = subtotal
        self.subtotalDisplay = subtotalDisplay
        self.subtotalInPayoutCurrency = subtotalInPayoutCurrency
        self.subtotalInPayoutCurrencyDisplay = subtotalInPayoutCurrencyDisplay
        self.notes = notes
        self.tags = tags
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.order = try container.decodeIfPresent(String.self, forKey: .order)
        self.reference = try container.decodeIfPresent(String.self, forKey: .reference)
        self.account = try container.decodeIfPresent(String.self, forKey: .account)
        self.currency = try container.decodeIfPresent(String.self, forKey: .currency)
        self.payoutCurrency = try container.decodeIfPresent(String.self, forKey: .payoutCurrency)
        self.total = try container.decodeIfPresent(Double.self, forKey: .total)
        self.totalDisplay = try container.decodeIfPresent(String.self, forKey: .totalDisplay)
        self.totalInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .totalInPayoutCurrency)
        self.totalInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .totalInPayoutCurrencyDisplay)
        self.tax = try container.decodeIfPresent(Double.self, forKey: .tax)
        self.taxDisplay = try container.decodeIfPresent(String.self, forKey: .taxDisplay)
        self.taxInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .taxInPayoutCurrency)
        self.taxInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .taxInPayoutCurrencyDisplay)
        self.subtotal = try container.decodeIfPresent(Double.self, forKey: .subtotal)
        self.subtotalDisplay = try container.decodeIfPresent(String.self, forKey: .subtotalDisplay)
        self.subtotalInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .subtotalInPayoutCurrency)
        self.subtotalInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .subtotalInPayoutCurrencyDisplay)
        self.notes = try container.decodeIfPresent([String].self, forKey: .notes)
        self.tags = try container.decodeIfPresent([String: String].self, forKey: .tags)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.order, forKey: .order)
        try container.encodeIfPresent(self.reference, forKey: .reference)
        try container.encodeIfPresent(self.account, forKey: .account)
        try container.encodeIfPresent(self.currency, forKey: .currency)
        try container.encodeIfPresent(self.payoutCurrency, forKey: .payoutCurrency)
        try container.encodeIfPresent(self.total, forKey: .total)
        try container.encodeIfPresent(self.totalDisplay, forKey: .totalDisplay)
        try container.encodeIfPresent(self.totalInPayoutCurrency, forKey: .totalInPayoutCurrency)
        try container.encodeIfPresent(self.totalInPayoutCurrencyDisplay, forKey: .totalInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.tax, forKey: .tax)
        try container.encodeIfPresent(self.taxDisplay, forKey: .taxDisplay)
        try container.encodeIfPresent(self.taxInPayoutCurrency, forKey: .taxInPayoutCurrency)
        try container.encodeIfPresent(self.taxInPayoutCurrencyDisplay, forKey: .taxInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.subtotal, forKey: .subtotal)
        try container.encodeIfPresent(self.subtotalDisplay, forKey: .subtotalDisplay)
        try container.encodeIfPresent(self.subtotalInPayoutCurrency, forKey: .subtotalInPayoutCurrency)
        try container.encodeIfPresent(self.subtotalInPayoutCurrencyDisplay, forKey: .subtotalInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.notes, forKey: .notes)
        try container.encodeIfPresent(self.tags, forKey: .tags)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case order
        case reference
        case account
        case currency
        case payoutCurrency
        case total
        case totalDisplay
        case totalInPayoutCurrency
        case totalInPayoutCurrencyDisplay
        case tax
        case taxDisplay
        case taxInPayoutCurrency
        case taxInPayoutCurrencyDisplay
        case subtotal
        case subtotalDisplay
        case subtotalInPayoutCurrency
        case subtotalInPayoutCurrencyDisplay
        case notes
        case tags
    }
}