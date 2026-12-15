import Foundation

public struct GetOrdersById: Codable, Hashable, Sendable {
    /// Unique order ID.
    public let order: String?
    /// Unique ID, same as order ID.
    public let id: String?
    /// External reference number.
    public let reference: String?
    /// Purchase order number used as a reference for the buyer.
    public let buyerReference: Nullable<String>?
    /// IP address of the buyer.
    public let ipAddress: String?
    /// Indicates if the order is completed.
    public let completed: Bool?
    /// Timestamp in milliseconds of last change.
    public let changed: Int64?
    /// Unix timestamp in milliseconds for the changed value.
    public let changedValue: Int64?
    /// Unix timestamp in seconds indicating the last change.
    public let changedInSeconds: Int64?
    /// Human-readable date format.
    public let changedDisplay: String?
    /// Date in ISO 8601 format.
    public let changedDisplayIso8601: CalendarDate?
    /// Date in a format commonly used in emails.
    public let changedDisplayEmailEnhancements: String?
    /// Date and time in a format commonly used in emails.
    public let changedDisplayEmailEnhancementsWithTime: String?
    /// Two-letter language code (<a href="https://en.wikipedia.org/wiki/List_of_ISO_639_language_codes">ISO 639</a>) of the order language.
    public let language: String?
    /// Indicates if the order is a live order or a test order; 'true' indicates a live order and 'false' indicates a test order.
    public let live: Bool?
    /// Three-letter currency code (<a href="https://en.wikipedia.org/wiki/ISO_4217">ISO 4217</a>) used in the order.
    public let currency: String?
    /// Currency used for payouts.
    public let payoutCurrency: String?
    /// Sales estimate or proposal associated with the order. If no quote is applicable, this property returns a 'null' value.
    public let quote: String?
    /// URL of the associated invoice.
    public let invoiceUrl: String?
    /// Payment method used (e.g., creditcard, paypal, amazon, wire)
    public let paymentMethodType: String?
    /// Date the order was last modified
    public let changedDate: Date?
    /// Human-readable changed date
    public let changedDateDisplay: String?
    /// Changed date as epoch milliseconds
    public let changedDateValue: Int64?
    /// Last four digits of payment card. Contains payment info.
    public let lastFourDigits: String?
    /// Email associated with payment method (e.g., PayPal email). Contains PII.
    public let paymentMethodEmail: String?
    /// Formatted total discount for display
    public let discountTotalDisplay: String?
    /// FastSpring-generated customer site or storefront ID.
    public let siteId: String?
    /// FastSpring-generated customer account ID.
    public let account: String?
    /// Total amount of the order.
    public let total: Float?
    /// Display format of the total amount.
    public let totalDisplay: String?
    /// Total amount of the order in the payout currency.
    public let totalInPayoutCurrency: Float?
    /// Display format of the total amount in the payout currency.
    public let totalInPayoutCurrencyDisplay: String?
    /// Tax amount.
    public let tax: Float?
    /// Display format of the tax amount.
    public let taxDisplay: String?
    /// Tax amount of the order in the payout currency.
    public let taxInPayoutCurrency: Float?
    /// Display format of the tax amount in the payout currency.
    public let taxInPayoutCurrencyDisplay: String?
    /// Subtotal amount of the order.
    public let subtotal: Float?
    /// Display format of the subtotal amount.
    public let subtotalDisplay: String?
    /// Subtotal amount of the order in the payout currency.
    public let subtotalInPayoutCurrency: Float?
    /// Display format of the subtotal amount in the payout currency.
    public let subtotalInPayoutCurrencyDisplay: String?
    /// Total amount of all discounts associated with the order. This displays in the currency associated with the subscription instance.
    public let discount: Float?
    /// Total amount of all discounts associated with the order, formatted for display in the associated currency.
    public let discountDisplay: String?
    /// Total amount of all discounts associated with the order, in your disbursement currency.
    public let discountInPayoutCurrency: Float?
    /// Total amount of all discounts associated with the order, formatted for display in your FastSpring disbursements currency.
    public let discountInPayoutCurrencyDisplay: String?
    /// Discount amount, including tax.
    public let discountWithTax: Float?
    /// Discount amount including tax, formatted for display in the transaction's currency.
    public let discountWithTaxDisplay: String?
    /// Discount amount including tax, in the currency of your FastSpring disbursements.
    public let discountWithTaxInPayoutCurrency: Float?
    /// Discount amount including tax, formatted for display in the currency of your FastSpring disbursements.
    public let discountWithTaxInPayoutCurrencyDisplay: String?
    /// The description information sent to the payment account for display on the customer's statement.
    public let billDescriptor: String?
    /// Details about the transaction's payment method.
    public let payment: GetOrdersByIdPayment?
    public let customer: GetOrdersByIdCustomer?
    /// Address information associated with the order.
    public let address: GetOrdersByIdAddress?
    /// Customer and gift recipient information. This differs from customer and address information on gift purchases.
    public let recipients: [GetOrdersByIdRecipientsItem]?
    /// Internal order notes. You can add notes within the app.
    public let notes: [GetOrdersByIdNotesItem]?
    /// List of items in the order.
    public let items: [GetOrdersByIdItemsItem]?
    /// The action performed by the API.
    public let action: String?
    /// The result of the action (e.g., success or error).
    public let result: String?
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
        quote: String? = nil,
        invoiceUrl: String? = nil,
        paymentMethodType: String? = nil,
        changedDate: Date? = nil,
        changedDateDisplay: String? = nil,
        changedDateValue: Int64? = nil,
        lastFourDigits: String? = nil,
        paymentMethodEmail: String? = nil,
        discountTotalDisplay: String? = nil,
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
        payment: GetOrdersByIdPayment? = nil,
        customer: GetOrdersByIdCustomer? = nil,
        address: GetOrdersByIdAddress? = nil,
        recipients: [GetOrdersByIdRecipientsItem]? = nil,
        notes: [GetOrdersByIdNotesItem]? = nil,
        items: [GetOrdersByIdItemsItem]? = nil,
        action: String? = nil,
        result: String? = nil,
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
        self.paymentMethodType = paymentMethodType
        self.changedDate = changedDate
        self.changedDateDisplay = changedDateDisplay
        self.changedDateValue = changedDateValue
        self.lastFourDigits = lastFourDigits
        self.paymentMethodEmail = paymentMethodEmail
        self.discountTotalDisplay = discountTotalDisplay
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
        self.action = action
        self.result = result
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
        self.quote = try container.decodeIfPresent(String.self, forKey: .quote)
        self.invoiceUrl = try container.decodeIfPresent(String.self, forKey: .invoiceUrl)
        self.paymentMethodType = try container.decodeIfPresent(String.self, forKey: .paymentMethodType)
        self.changedDate = try container.decodeIfPresent(Date.self, forKey: .changedDate)
        self.changedDateDisplay = try container.decodeIfPresent(String.self, forKey: .changedDateDisplay)
        self.changedDateValue = try container.decodeIfPresent(Int64.self, forKey: .changedDateValue)
        self.lastFourDigits = try container.decodeIfPresent(String.self, forKey: .lastFourDigits)
        self.paymentMethodEmail = try container.decodeIfPresent(String.self, forKey: .paymentMethodEmail)
        self.discountTotalDisplay = try container.decodeIfPresent(String.self, forKey: .discountTotalDisplay)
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
        self.payment = try container.decodeIfPresent(GetOrdersByIdPayment.self, forKey: .payment)
        self.customer = try container.decodeIfPresent(GetOrdersByIdCustomer.self, forKey: .customer)
        self.address = try container.decodeIfPresent(GetOrdersByIdAddress.self, forKey: .address)
        self.recipients = try container.decodeIfPresent([GetOrdersByIdRecipientsItem].self, forKey: .recipients)
        self.notes = try container.decodeIfPresent([GetOrdersByIdNotesItem].self, forKey: .notes)
        self.items = try container.decodeIfPresent([GetOrdersByIdItemsItem].self, forKey: .items)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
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
        try container.encodeIfPresent(self.quote, forKey: .quote)
        try container.encodeIfPresent(self.invoiceUrl, forKey: .invoiceUrl)
        try container.encodeIfPresent(self.paymentMethodType, forKey: .paymentMethodType)
        try container.encodeIfPresent(self.changedDate, forKey: .changedDate)
        try container.encodeIfPresent(self.changedDateDisplay, forKey: .changedDateDisplay)
        try container.encodeIfPresent(self.changedDateValue, forKey: .changedDateValue)
        try container.encodeIfPresent(self.lastFourDigits, forKey: .lastFourDigits)
        try container.encodeIfPresent(self.paymentMethodEmail, forKey: .paymentMethodEmail)
        try container.encodeIfPresent(self.discountTotalDisplay, forKey: .discountTotalDisplay)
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
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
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
        case paymentMethodType
        case changedDate
        case changedDateDisplay
        case changedDateValue
        case lastFourDigits
        case paymentMethodEmail
        case discountTotalDisplay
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
        case action
        case result
    }
}