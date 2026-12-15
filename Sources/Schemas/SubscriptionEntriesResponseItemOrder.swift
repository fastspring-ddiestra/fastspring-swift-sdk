import Foundation

/// Details about the order associated with the subscription.
public struct SubscriptionEntriesResponseItemOrder: Codable, Hashable, Sendable {
    /// Unique identifier for the order.
    public let order: String?
    /// Another identifier for the order.
    public let id: String?
    /// Order reference number.
    public let reference: String?
    /// Reference for the buyer, if provided.
    public let buyerReference: Nullable<String>?
    /// IP address of the buyer.
    public let ipAddress: String?
    /// Indicates if the order is completed.
    public let completed: Bool?
    /// Timestamp of the last change.
    public let changed: Int64?
    /// Value of the timestamp of the last change.
    public let changedValue: Int64?
    /// Timestamp in seconds of the last change.
    public let changedInSeconds: Int64?
    /// Human-readable display of the change date.
    public let changedDisplay: String?
    /// ISO 8601 format of the change date.
    public let changedDisplayIso8601: CalendarDate?
    /// Email-enhanced display of the change date.
    public let changedDisplayEmailEnhancements: String?
    /// Enhanced display of the change date with time.
    public let changedDisplayEmailEnhancementsWithTime: String?
    /// Language code for the order.
    public let language: String?
    /// Indicates if the order is live.
    public let live: Bool?
    /// Currency used in the order.
    public let currency: String?
    /// Payout currency used in the order.
    public let payoutCurrency: String?
    /// Quote identifier for the order.
    public let quote: Nullable<String>?
    /// URL to the invoice of the order.
    public let invoiceUrl: String?
    /// Identifier for the site associated with the order.
    public let siteId: String?
    /// Identifier for the account associated with the order.
    public let account: String?
    /// Total amount for the order.
    public let total: Float?
    /// Display of the total amount in currency format.
    public let totalDisplay: String?
    /// Total amount in payout currency.
    public let totalInPayoutCurrency: Float?
    /// Display of the total in payout currency format.
    public let totalInPayoutCurrencyDisplay: String?
    /// Tax applied to the order.
    public let tax: Float?
    /// Tax amount in currency format.
    public let taxDisplay: String?
    /// Tax in payout currency.
    public let taxInPayoutCurrency: Float?
    /// Display of tax in payout currency format.
    public let taxInPayoutCurrencyDisplay: String?
    /// Subtotal of the order before tax and discounts.
    public let subtotal: Float?
    /// Subtotal in currency format.
    public let subtotalDisplay: String?
    /// Subtotal in payout currency.
    public let subtotalInPayoutCurrency: Float?
    /// Display of the subtotal in payout currency format.
    public let subtotalInPayoutCurrencyDisplay: String?
    /// Discount applied to the order.
    public let discount: Float?
    /// Display of the discount in currency format.
    public let discountDisplay: String?
    /// Discount in payout currency.
    public let discountInPayoutCurrency: Float?
    /// Display of the discount in payout currency format.
    public let discountInPayoutCurrencyDisplay: String?
    /// Discount including tax.
    public let discountWithTax: Float?
    /// Display of the discount with tax in currency format.
    public let discountWithTaxDisplay: String?
    /// Discount with tax in payout currency.
    public let discountWithTaxInPayoutCurrency: Float?
    /// Display of discount with tax in payout currency.
    public let discountWithTaxInPayoutCurrencyDisplay: String?
    /// Descriptor shown on billing statements.
    public let billDescriptor: String?
    /// Payment details for the order.
    public let payment: SubscriptionEntriesResponseItemOrderPayment?
    /// Customer details associated with the order.
    public let customer: SubscriptionEntriesResponseItemOrderCustomer?
    /// Billing address of the customer.
    public let address: SubscriptionEntriesResponseItemOrderAddress?
    /// List of recipients associated with the order.
    public let recipients: [SubscriptionEntriesResponseItemOrderRecipientsItem]?
    /// Notes or comments associated with the order.
    public let notes: [String]?
    /// List of items in the order.
    public let items: [SubscriptionEntriesResponseItemOrderItemsItem]?
    /// List of returns associated with the order.
    public let returns: [SubscriptionEntriesResponseItemOrderReturnsItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        order: String? = nil,
        id: String? = nil,
        reference: String? = nil,
        buyerReference: Nullable<String>? = nil,
        ipAddress: String? = nil,
        completed: Bool? = nil,
        changed: Int64? = nil,
        changedValue: Int64? = nil,
        changedInSeconds: Int64? = nil,
        changedDisplay: String? = nil,
        changedDisplayIso8601: CalendarDate? = nil,
        changedDisplayEmailEnhancements: String? = nil,
        changedDisplayEmailEnhancementsWithTime: String? = nil,
        language: String? = nil,
        live: Bool? = nil,
        currency: String? = nil,
        payoutCurrency: String? = nil,
        quote: Nullable<String>? = nil,
        invoiceUrl: String? = nil,
        siteId: String? = nil,
        account: String? = nil,
        total: Float? = nil,
        totalDisplay: String? = nil,
        totalInPayoutCurrency: Float? = nil,
        totalInPayoutCurrencyDisplay: String? = nil,
        tax: Float? = nil,
        taxDisplay: String? = nil,
        taxInPayoutCurrency: Float? = nil,
        taxInPayoutCurrencyDisplay: String? = nil,
        subtotal: Float? = nil,
        subtotalDisplay: String? = nil,
        subtotalInPayoutCurrency: Float? = nil,
        subtotalInPayoutCurrencyDisplay: String? = nil,
        discount: Float? = nil,
        discountDisplay: String? = nil,
        discountInPayoutCurrency: Float? = nil,
        discountInPayoutCurrencyDisplay: String? = nil,
        discountWithTax: Float? = nil,
        discountWithTaxDisplay: String? = nil,
        discountWithTaxInPayoutCurrency: Float? = nil,
        discountWithTaxInPayoutCurrencyDisplay: String? = nil,
        billDescriptor: String? = nil,
        payment: SubscriptionEntriesResponseItemOrderPayment? = nil,
        customer: SubscriptionEntriesResponseItemOrderCustomer? = nil,
        address: SubscriptionEntriesResponseItemOrderAddress? = nil,
        recipients: [SubscriptionEntriesResponseItemOrderRecipientsItem]? = nil,
        notes: [String]? = nil,
        items: [SubscriptionEntriesResponseItemOrderItemsItem]? = nil,
        returns: [SubscriptionEntriesResponseItemOrderReturnsItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.order = order
        self.id = id
        self.reference = reference
        self.buyerReference = buyerReference
        self.ipAddress = ipAddress
        self.completed = completed
        self.changed = changed
        self.changedValue = changedValue
        self.changedInSeconds = changedInSeconds
        self.changedDisplay = changedDisplay
        self.changedDisplayIso8601 = changedDisplayIso8601
        self.changedDisplayEmailEnhancements = changedDisplayEmailEnhancements
        self.changedDisplayEmailEnhancementsWithTime = changedDisplayEmailEnhancementsWithTime
        self.language = language
        self.live = live
        self.currency = currency
        self.payoutCurrency = payoutCurrency
        self.quote = quote
        self.invoiceUrl = invoiceUrl
        self.siteId = siteId
        self.account = account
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
        self.discount = discount
        self.discountDisplay = discountDisplay
        self.discountInPayoutCurrency = discountInPayoutCurrency
        self.discountInPayoutCurrencyDisplay = discountInPayoutCurrencyDisplay
        self.discountWithTax = discountWithTax
        self.discountWithTaxDisplay = discountWithTaxDisplay
        self.discountWithTaxInPayoutCurrency = discountWithTaxInPayoutCurrency
        self.discountWithTaxInPayoutCurrencyDisplay = discountWithTaxInPayoutCurrencyDisplay
        self.billDescriptor = billDescriptor
        self.payment = payment
        self.customer = customer
        self.address = address
        self.recipients = recipients
        self.notes = notes
        self.items = items
        self.returns = returns
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.order = try container.decodeIfPresent(String.self, forKey: .order)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.reference = try container.decodeIfPresent(String.self, forKey: .reference)
        self.buyerReference = try container.decodeNullableIfPresent(String.self, forKey: .buyerReference)
        self.ipAddress = try container.decodeIfPresent(String.self, forKey: .ipAddress)
        self.completed = try container.decodeIfPresent(Bool.self, forKey: .completed)
        self.changed = try container.decodeIfPresent(Int64.self, forKey: .changed)
        self.changedValue = try container.decodeIfPresent(Int64.self, forKey: .changedValue)
        self.changedInSeconds = try container.decodeIfPresent(Int64.self, forKey: .changedInSeconds)
        self.changedDisplay = try container.decodeIfPresent(String.self, forKey: .changedDisplay)
        self.changedDisplayIso8601 = try container.decodeIfPresent(CalendarDate.self, forKey: .changedDisplayIso8601)
        self.changedDisplayEmailEnhancements = try container.decodeIfPresent(String.self, forKey: .changedDisplayEmailEnhancements)
        self.changedDisplayEmailEnhancementsWithTime = try container.decodeIfPresent(String.self, forKey: .changedDisplayEmailEnhancementsWithTime)
        self.language = try container.decodeIfPresent(String.self, forKey: .language)
        self.live = try container.decodeIfPresent(Bool.self, forKey: .live)
        self.currency = try container.decodeIfPresent(String.self, forKey: .currency)
        self.payoutCurrency = try container.decodeIfPresent(String.self, forKey: .payoutCurrency)
        self.quote = try container.decodeNullableIfPresent(String.self, forKey: .quote)
        self.invoiceUrl = try container.decodeIfPresent(String.self, forKey: .invoiceUrl)
        self.siteId = try container.decodeIfPresent(String.self, forKey: .siteId)
        self.account = try container.decodeIfPresent(String.self, forKey: .account)
        self.total = try container.decodeIfPresent(Float.self, forKey: .total)
        self.totalDisplay = try container.decodeIfPresent(String.self, forKey: .totalDisplay)
        self.totalInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .totalInPayoutCurrency)
        self.totalInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .totalInPayoutCurrencyDisplay)
        self.tax = try container.decodeIfPresent(Float.self, forKey: .tax)
        self.taxDisplay = try container.decodeIfPresent(String.self, forKey: .taxDisplay)
        self.taxInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .taxInPayoutCurrency)
        self.taxInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .taxInPayoutCurrencyDisplay)
        self.subtotal = try container.decodeIfPresent(Float.self, forKey: .subtotal)
        self.subtotalDisplay = try container.decodeIfPresent(String.self, forKey: .subtotalDisplay)
        self.subtotalInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .subtotalInPayoutCurrency)
        self.subtotalInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .subtotalInPayoutCurrencyDisplay)
        self.discount = try container.decodeIfPresent(Float.self, forKey: .discount)
        self.discountDisplay = try container.decodeIfPresent(String.self, forKey: .discountDisplay)
        self.discountInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .discountInPayoutCurrency)
        self.discountInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .discountInPayoutCurrencyDisplay)
        self.discountWithTax = try container.decodeIfPresent(Float.self, forKey: .discountWithTax)
        self.discountWithTaxDisplay = try container.decodeIfPresent(String.self, forKey: .discountWithTaxDisplay)
        self.discountWithTaxInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .discountWithTaxInPayoutCurrency)
        self.discountWithTaxInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .discountWithTaxInPayoutCurrencyDisplay)
        self.billDescriptor = try container.decodeIfPresent(String.self, forKey: .billDescriptor)
        self.payment = try container.decodeIfPresent(SubscriptionEntriesResponseItemOrderPayment.self, forKey: .payment)
        self.customer = try container.decodeIfPresent(SubscriptionEntriesResponseItemOrderCustomer.self, forKey: .customer)
        self.address = try container.decodeIfPresent(SubscriptionEntriesResponseItemOrderAddress.self, forKey: .address)
        self.recipients = try container.decodeIfPresent([SubscriptionEntriesResponseItemOrderRecipientsItem].self, forKey: .recipients)
        self.notes = try container.decodeIfPresent([String].self, forKey: .notes)
        self.items = try container.decodeIfPresent([SubscriptionEntriesResponseItemOrderItemsItem].self, forKey: .items)
        self.returns = try container.decodeIfPresent([SubscriptionEntriesResponseItemOrderReturnsItem].self, forKey: .returns)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.order, forKey: .order)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.reference, forKey: .reference)
        try container.encodeNullableIfPresent(self.buyerReference, forKey: .buyerReference)
        try container.encodeIfPresent(self.ipAddress, forKey: .ipAddress)
        try container.encodeIfPresent(self.completed, forKey: .completed)
        try container.encodeIfPresent(self.changed, forKey: .changed)
        try container.encodeIfPresent(self.changedValue, forKey: .changedValue)
        try container.encodeIfPresent(self.changedInSeconds, forKey: .changedInSeconds)
        try container.encodeIfPresent(self.changedDisplay, forKey: .changedDisplay)
        try container.encodeIfPresent(self.changedDisplayIso8601, forKey: .changedDisplayIso8601)
        try container.encodeIfPresent(self.changedDisplayEmailEnhancements, forKey: .changedDisplayEmailEnhancements)
        try container.encodeIfPresent(self.changedDisplayEmailEnhancementsWithTime, forKey: .changedDisplayEmailEnhancementsWithTime)
        try container.encodeIfPresent(self.language, forKey: .language)
        try container.encodeIfPresent(self.live, forKey: .live)
        try container.encodeIfPresent(self.currency, forKey: .currency)
        try container.encodeIfPresent(self.payoutCurrency, forKey: .payoutCurrency)
        try container.encodeNullableIfPresent(self.quote, forKey: .quote)
        try container.encodeIfPresent(self.invoiceUrl, forKey: .invoiceUrl)
        try container.encodeIfPresent(self.siteId, forKey: .siteId)
        try container.encodeIfPresent(self.account, forKey: .account)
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
        try container.encodeIfPresent(self.discount, forKey: .discount)
        try container.encodeIfPresent(self.discountDisplay, forKey: .discountDisplay)
        try container.encodeIfPresent(self.discountInPayoutCurrency, forKey: .discountInPayoutCurrency)
        try container.encodeIfPresent(self.discountInPayoutCurrencyDisplay, forKey: .discountInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.discountWithTax, forKey: .discountWithTax)
        try container.encodeIfPresent(self.discountWithTaxDisplay, forKey: .discountWithTaxDisplay)
        try container.encodeIfPresent(self.discountWithTaxInPayoutCurrency, forKey: .discountWithTaxInPayoutCurrency)
        try container.encodeIfPresent(self.discountWithTaxInPayoutCurrencyDisplay, forKey: .discountWithTaxInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.billDescriptor, forKey: .billDescriptor)
        try container.encodeIfPresent(self.payment, forKey: .payment)
        try container.encodeIfPresent(self.customer, forKey: .customer)
        try container.encodeIfPresent(self.address, forKey: .address)
        try container.encodeIfPresent(self.recipients, forKey: .recipients)
        try container.encodeIfPresent(self.notes, forKey: .notes)
        try container.encodeIfPresent(self.items, forKey: .items)
        try container.encodeIfPresent(self.returns, forKey: .returns)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case order
        case id
        case reference
        case buyerReference
        case ipAddress
        case completed
        case changed
        case changedValue
        case changedInSeconds
        case changedDisplay
        case changedDisplayIso8601 = "changedDisplayISO8601"
        case changedDisplayEmailEnhancements
        case changedDisplayEmailEnhancementsWithTime
        case language
        case live
        case currency
        case payoutCurrency
        case quote
        case invoiceUrl
        case siteId
        case account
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
        case discount
        case discountDisplay
        case discountInPayoutCurrency
        case discountInPayoutCurrencyDisplay
        case discountWithTax
        case discountWithTaxDisplay
        case discountWithTaxInPayoutCurrency
        case discountWithTaxInPayoutCurrencyDisplay
        case billDescriptor
        case payment
        case customer
        case address
        case recipients
        case notes
        case items
        case returns
    }
}