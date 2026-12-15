import Foundation

public struct PostReturnsResponseReturnsItem: Codable, Hashable, Sendable {
    /// Unique identifier to reference a specific return.
    public let `return`: String?
    /// Quote identifier associated with the return, if any.
    public let quote: Nullable<String>?
    /// Reference code for the return.
    public let reference: String?
    /// Indicates whether the return process has been completed.
    public let completed: Bool?
    /// Timestamp indicating when the return was last changed.
    public let changed: Double?
    /// Value representing when the return was changed.
    public let changedValue: Double?
    /// Timestamp in seconds indicating when the return was changed.
    public let changedInSeconds: Double?
    /// Formatted display date for when the return was changed.
    public let changedDisplay: String?
    /// ISO8601 formatted date for when the return was changed.
    public let changedDisplayIso8601: CalendarDate?
    /// Indicates if the return is live.
    public let live: Bool?
    /// Identifier for the account associated with the return.
    public let account: String?
    /// Currency of the return amount.
    public let currency: String?
    /// Currency in which the payout is made.
    public let payoutCurrency: String?
    /// Total return amount.
    public let totalReturn: Double?
    /// Formatted display of the total return amount.
    public let totalReturnDisplay: String?
    /// Total return amount in payout currency.
    public let totalReturnInPayoutCurrency: Double?
    /// Formatted display of the total return amount in payout currency.
    public let totalReturnInPayoutCurrencyDisplay: String?
    /// Tax amount on the return.
    public let tax: Double?
    /// Formatted display of the tax amount on the return.
    public let taxDisplay: String?
    /// Tax amount in payout currency.
    public let taxInPayoutCurrency: Double?
    /// Formatted display of the tax amount in payout currency.
    public let taxInPayoutCurrencyDisplay: String?
    /// Subtotal amount of the return.
    public let subtotal: Double?
    /// Formatted display of the subtotal amount.
    public let subtotalDisplay: String?
    /// Subtotal amount in payout currency.
    public let subtotalInPayoutCurrency: Double?
    /// Formatted display of the subtotal amount in payout currency.
    public let subtotalInPayoutCurrencyDisplay: String?
    /// Total refund amount in payout currency.
    public let totalRefundInPayoutCurrency: Double?
    /// Payment details associated with the return.
    public let payment: PostReturnsResponseReturnsItemPayment?
    /// Reason for the return.
    public let reason: String?
    /// Additional notes regarding the return.
    public let note: String?
    /// Type of the return.
    public let type: String?
    /// Type of performer handling the refund.
    public let refundPerformerType: String?
    /// Source component of the refund.
    public let refundSourceComponent: String?
    /// Original order details associated with the return.
    public let original: PostReturnsResponseReturnsItemOriginal?
    /// Customer details associated with the return.
    public let customer: PostReturnsResponseReturnsItemCustomer?
    public let items: [PostReturnsResponseReturnsItemItemsItem]?
    /// Identifier of the performer handling the refund.
    public let refundPerformer: String?
    /// Action taken for the refund.
    public let action: String?
    /// Result of the refund action.
    public let result: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        return: String? = nil,
        quote: Nullable<String>? = nil,
        reference: String? = nil,
        completed: Bool? = nil,
        changed: Double? = nil,
        changedValue: Double? = nil,
        changedInSeconds: Double? = nil,
        changedDisplay: String? = nil,
        changedDisplayIso8601: CalendarDate? = nil,
        live: Bool? = nil,
        account: String? = nil,
        currency: String? = nil,
        payoutCurrency: String? = nil,
        totalReturn: Double? = nil,
        totalReturnDisplay: String? = nil,
        totalReturnInPayoutCurrency: Double? = nil,
        totalReturnInPayoutCurrencyDisplay: String? = nil,
        tax: Double? = nil,
        taxDisplay: String? = nil,
        taxInPayoutCurrency: Double? = nil,
        taxInPayoutCurrencyDisplay: String? = nil,
        subtotal: Double? = nil,
        subtotalDisplay: String? = nil,
        subtotalInPayoutCurrency: Double? = nil,
        subtotalInPayoutCurrencyDisplay: String? = nil,
        totalRefundInPayoutCurrency: Double? = nil,
        payment: PostReturnsResponseReturnsItemPayment? = nil,
        reason: String? = nil,
        note: String? = nil,
        type: String? = nil,
        refundPerformerType: String? = nil,
        refundSourceComponent: String? = nil,
        original: PostReturnsResponseReturnsItemOriginal? = nil,
        customer: PostReturnsResponseReturnsItemCustomer? = nil,
        items: [PostReturnsResponseReturnsItemItemsItem]? = nil,
        refundPerformer: String? = nil,
        action: String? = nil,
        result: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.return = `return`
        self.quote = quote
        self.reference = reference
        self.completed = completed
        self.changed = changed
        self.changedValue = changedValue
        self.changedInSeconds = changedInSeconds
        self.changedDisplay = changedDisplay
        self.changedDisplayIso8601 = changedDisplayIso8601
        self.live = live
        self.account = account
        self.currency = currency
        self.payoutCurrency = payoutCurrency
        self.totalReturn = totalReturn
        self.totalReturnDisplay = totalReturnDisplay
        self.totalReturnInPayoutCurrency = totalReturnInPayoutCurrency
        self.totalReturnInPayoutCurrencyDisplay = totalReturnInPayoutCurrencyDisplay
        self.tax = tax
        self.taxDisplay = taxDisplay
        self.taxInPayoutCurrency = taxInPayoutCurrency
        self.taxInPayoutCurrencyDisplay = taxInPayoutCurrencyDisplay
        self.subtotal = subtotal
        self.subtotalDisplay = subtotalDisplay
        self.subtotalInPayoutCurrency = subtotalInPayoutCurrency
        self.subtotalInPayoutCurrencyDisplay = subtotalInPayoutCurrencyDisplay
        self.totalRefundInPayoutCurrency = totalRefundInPayoutCurrency
        self.payment = payment
        self.reason = reason
        self.note = note
        self.type = type
        self.refundPerformerType = refundPerformerType
        self.refundSourceComponent = refundSourceComponent
        self.original = original
        self.customer = customer
        self.items = items
        self.refundPerformer = refundPerformer
        self.action = action
        self.result = result
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.return = try container.decodeIfPresent(String.self, forKey: .return)
        self.quote = try container.decodeNullableIfPresent(String.self, forKey: .quote)
        self.reference = try container.decodeIfPresent(String.self, forKey: .reference)
        self.completed = try container.decodeIfPresent(Bool.self, forKey: .completed)
        self.changed = try container.decodeIfPresent(Double.self, forKey: .changed)
        self.changedValue = try container.decodeIfPresent(Double.self, forKey: .changedValue)
        self.changedInSeconds = try container.decodeIfPresent(Double.self, forKey: .changedInSeconds)
        self.changedDisplay = try container.decodeIfPresent(String.self, forKey: .changedDisplay)
        self.changedDisplayIso8601 = try container.decodeIfPresent(CalendarDate.self, forKey: .changedDisplayIso8601)
        self.live = try container.decodeIfPresent(Bool.self, forKey: .live)
        self.account = try container.decodeIfPresent(String.self, forKey: .account)
        self.currency = try container.decodeIfPresent(String.self, forKey: .currency)
        self.payoutCurrency = try container.decodeIfPresent(String.self, forKey: .payoutCurrency)
        self.totalReturn = try container.decodeIfPresent(Double.self, forKey: .totalReturn)
        self.totalReturnDisplay = try container.decodeIfPresent(String.self, forKey: .totalReturnDisplay)
        self.totalReturnInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .totalReturnInPayoutCurrency)
        self.totalReturnInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .totalReturnInPayoutCurrencyDisplay)
        self.tax = try container.decodeIfPresent(Double.self, forKey: .tax)
        self.taxDisplay = try container.decodeIfPresent(String.self, forKey: .taxDisplay)
        self.taxInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .taxInPayoutCurrency)
        self.taxInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .taxInPayoutCurrencyDisplay)
        self.subtotal = try container.decodeIfPresent(Double.self, forKey: .subtotal)
        self.subtotalDisplay = try container.decodeIfPresent(String.self, forKey: .subtotalDisplay)
        self.subtotalInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .subtotalInPayoutCurrency)
        self.subtotalInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .subtotalInPayoutCurrencyDisplay)
        self.totalRefundInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .totalRefundInPayoutCurrency)
        self.payment = try container.decodeIfPresent(PostReturnsResponseReturnsItemPayment.self, forKey: .payment)
        self.reason = try container.decodeIfPresent(String.self, forKey: .reason)
        self.note = try container.decodeIfPresent(String.self, forKey: .note)
        self.type = try container.decodeIfPresent(String.self, forKey: .type)
        self.refundPerformerType = try container.decodeIfPresent(String.self, forKey: .refundPerformerType)
        self.refundSourceComponent = try container.decodeIfPresent(String.self, forKey: .refundSourceComponent)
        self.original = try container.decodeIfPresent(PostReturnsResponseReturnsItemOriginal.self, forKey: .original)
        self.customer = try container.decodeIfPresent(PostReturnsResponseReturnsItemCustomer.self, forKey: .customer)
        self.items = try container.decodeIfPresent([PostReturnsResponseReturnsItemItemsItem].self, forKey: .items)
        self.refundPerformer = try container.decodeIfPresent(String.self, forKey: .refundPerformer)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.return, forKey: .return)
        try container.encodeNullableIfPresent(self.quote, forKey: .quote)
        try container.encodeIfPresent(self.reference, forKey: .reference)
        try container.encodeIfPresent(self.completed, forKey: .completed)
        try container.encodeIfPresent(self.changed, forKey: .changed)
        try container.encodeIfPresent(self.changedValue, forKey: .changedValue)
        try container.encodeIfPresent(self.changedInSeconds, forKey: .changedInSeconds)
        try container.encodeIfPresent(self.changedDisplay, forKey: .changedDisplay)
        try container.encodeIfPresent(self.changedDisplayIso8601, forKey: .changedDisplayIso8601)
        try container.encodeIfPresent(self.live, forKey: .live)
        try container.encodeIfPresent(self.account, forKey: .account)
        try container.encodeIfPresent(self.currency, forKey: .currency)
        try container.encodeIfPresent(self.payoutCurrency, forKey: .payoutCurrency)
        try container.encodeIfPresent(self.totalReturn, forKey: .totalReturn)
        try container.encodeIfPresent(self.totalReturnDisplay, forKey: .totalReturnDisplay)
        try container.encodeIfPresent(self.totalReturnInPayoutCurrency, forKey: .totalReturnInPayoutCurrency)
        try container.encodeIfPresent(self.totalReturnInPayoutCurrencyDisplay, forKey: .totalReturnInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.tax, forKey: .tax)
        try container.encodeIfPresent(self.taxDisplay, forKey: .taxDisplay)
        try container.encodeIfPresent(self.taxInPayoutCurrency, forKey: .taxInPayoutCurrency)
        try container.encodeIfPresent(self.taxInPayoutCurrencyDisplay, forKey: .taxInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.subtotal, forKey: .subtotal)
        try container.encodeIfPresent(self.subtotalDisplay, forKey: .subtotalDisplay)
        try container.encodeIfPresent(self.subtotalInPayoutCurrency, forKey: .subtotalInPayoutCurrency)
        try container.encodeIfPresent(self.subtotalInPayoutCurrencyDisplay, forKey: .subtotalInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.totalRefundInPayoutCurrency, forKey: .totalRefundInPayoutCurrency)
        try container.encodeIfPresent(self.payment, forKey: .payment)
        try container.encodeIfPresent(self.reason, forKey: .reason)
        try container.encodeIfPresent(self.note, forKey: .note)
        try container.encodeIfPresent(self.type, forKey: .type)
        try container.encodeIfPresent(self.refundPerformerType, forKey: .refundPerformerType)
        try container.encodeIfPresent(self.refundSourceComponent, forKey: .refundSourceComponent)
        try container.encodeIfPresent(self.original, forKey: .original)
        try container.encodeIfPresent(self.customer, forKey: .customer)
        try container.encodeIfPresent(self.items, forKey: .items)
        try container.encodeIfPresent(self.refundPerformer, forKey: .refundPerformer)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case `return`
        case quote
        case reference
        case completed
        case changed
        case changedValue
        case changedInSeconds
        case changedDisplay
        case changedDisplayIso8601 = "changedDisplayISO8601"
        case live
        case account
        case currency
        case payoutCurrency
        case totalReturn
        case totalReturnDisplay
        case totalReturnInPayoutCurrency
        case totalReturnInPayoutCurrencyDisplay
        case tax
        case taxDisplay
        case taxInPayoutCurrency
        case taxInPayoutCurrencyDisplay
        case subtotal
        case subtotalDisplay
        case subtotalInPayoutCurrency
        case subtotalInPayoutCurrencyDisplay
        case totalRefundInPayoutCurrency
        case payment
        case reason
        case note
        case type
        case refundPerformerType
        case refundSourceComponent
        case original
        case customer
        case items
        case refundPerformer
        case action
        case result
    }
}