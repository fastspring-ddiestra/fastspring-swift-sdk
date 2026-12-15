import Foundation

public struct ListAllQuotesResponseEmbeddedQuotesItem: Codable, Hashable, Sendable {
    /// Unique identifier for the quote.
    public let id: String?
    /// Indicates if the quote was created by the buyer.
    public let buyerGenerated: Bool?
    /// Determines whether notes should be copied to the invoice.
    public let copyNotesToInvoice: Bool?
    /// Coupon code applied to the quote, if any.
    public let coupon: Nullable<String>?
    /// Timestamp when the quote was created.
    public let created: Date?
    /// Information about the user who created this quote.
    public let createdBy: ListAllQuotesResponseEmbeddedQuotesItemCreatedBy?
    /// Currency code used in the quote.
    public let currency: String?
    /// Discount amount in base currency.
    public let discount: Double?
    /// Formatted display of the discount in base currency.
    public let discountDisplay: String?
    /// Discount amount in the payout currency.
    public let discountInPayoutCurrency: Double?
    /// Formatted display of the discount in the payout currency.
    public let discountInPayoutCurrencyDisplay: String?
    /// Timestamp when the quote expires.
    public let expires: Date?
    /// Number of days until the quote expires.
    public let expirationDateDays: Int?
    /// Defines when the quote is fulfilled (e.g., ON_PAYMENT).
    public let fulfillmentTerm: ListAllQuotesResponseEmbeddedQuotesItemFulfillmentTerm?
    /// Array of items included in the quote.
    public let items: [ListAllQuotesResponseEmbeddedQuotesItemItemsItem]?
    /// Name or label for the quote.
    public let name: String?
    /// Additional notes for the quote.
    public let notes: Nullable<String>?
    /// Number of days for net payment terms.
    public let netTermsDays: Int?
    /// URL to view or manage the quote.
    public let quoteUrl: String?
    /// Recipient information for the quote.
    public let recipient: ListAllQuotesResponseEmbeddedQuotesItemRecipient?
    /// Address of the quote recipient.
    public let recipientAddress: ListAllQuotesResponseEmbeddedQuotesItemRecipientAddress?
    /// Identifier of the site associated with this quote.
    public let siteId: String?
    /// Current status of the quote.
    public let status: ListAllQuotesResponseEmbeddedQuotesItemStatus?
    /// Array of objects describing status transitions.
    public let statusHistory: [ListAllQuotesResponseEmbeddedQuotesItemStatusHistoryItem]?
    /// Subtotal in base currency before discounts and tax.
    public let subtotal: Double?
    /// Formatted display of the subtotal.
    public let subtotalDisplay: String?
    /// Subtotal in the payout currency.
    public let subtotalInPayoutCurrency: Double?
    /// Formatted display of the subtotal in the payout currency.
    public let subtotalInPayoutCurrencyDisplay: String?
    /// Array of tag objects associated with the quote.
    public let tags: [ListAllQuotesResponseEmbeddedQuotesItemTagsItem]?
    /// Total tax amount in base currency.
    public let tax: Double?
    /// Tax rate applied, if any.
    public let taxRate: Double?
    /// Type of tax applied (e.g., TAX, VAT).
    public let taxType: String?
    /// Final total in base currency, after discounts/tax.
    public let total: Double?
    /// Formatted display of the total amount.
    public let totalDisplay: String?
    /// Total in the payout currency.
    public let totalInPayoutCurrency: Double?
    /// Formatted display of the total in payout currency.
    public let totalInPayoutCurrencyDisplay: String?
    /// Timestamp when the quote was last updated.
    public let updated: Date?
    /// Tax ID associated with the quote, if any.
    public let taxId: Nullable<String>?
    /// Source from which the quote was generated (e.g., MANAGER).
    public let source: String?
    /// IP address from which the quote was created or updated.
    public let sourceIp: Nullable<String>?
    /// Reference to an associated order, if any.
    public let orderReference: Nullable<String>?
    /// Indicates whether the quote uses gross tax.
    public let isGrossTax: Bool?
    /// Invoice ID associated with this quote, if any.
    public let invoiceId: Nullable<String>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        buyerGenerated: Bool? = nil,
        copyNotesToInvoice: Bool? = nil,
        coupon: Nullable<String>? = nil,
        created: Date? = nil,
        createdBy: ListAllQuotesResponseEmbeddedQuotesItemCreatedBy? = nil,
        currency: String? = nil,
        discount: Double? = nil,
        discountDisplay: String? = nil,
        discountInPayoutCurrency: Double? = nil,
        discountInPayoutCurrencyDisplay: String? = nil,
        expires: Date? = nil,
        expirationDateDays: Int? = nil,
        fulfillmentTerm: ListAllQuotesResponseEmbeddedQuotesItemFulfillmentTerm? = nil,
        items: [ListAllQuotesResponseEmbeddedQuotesItemItemsItem]? = nil,
        name: String? = nil,
        notes: Nullable<String>? = nil,
        netTermsDays: Int? = nil,
        quoteUrl: String? = nil,
        recipient: ListAllQuotesResponseEmbeddedQuotesItemRecipient? = nil,
        recipientAddress: ListAllQuotesResponseEmbeddedQuotesItemRecipientAddress? = nil,
        siteId: String? = nil,
        status: ListAllQuotesResponseEmbeddedQuotesItemStatus? = nil,
        statusHistory: [ListAllQuotesResponseEmbeddedQuotesItemStatusHistoryItem]? = nil,
        subtotal: Double? = nil,
        subtotalDisplay: String? = nil,
        subtotalInPayoutCurrency: Double? = nil,
        subtotalInPayoutCurrencyDisplay: String? = nil,
        tags: [ListAllQuotesResponseEmbeddedQuotesItemTagsItem]? = nil,
        tax: Double? = nil,
        taxRate: Double? = nil,
        taxType: String? = nil,
        total: Double? = nil,
        totalDisplay: String? = nil,
        totalInPayoutCurrency: Double? = nil,
        totalInPayoutCurrencyDisplay: String? = nil,
        updated: Date? = nil,
        taxId: Nullable<String>? = nil,
        source: String? = nil,
        sourceIp: Nullable<String>? = nil,
        orderReference: Nullable<String>? = nil,
        isGrossTax: Bool? = nil,
        invoiceId: Nullable<String>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.buyerGenerated = buyerGenerated
        self.copyNotesToInvoice = copyNotesToInvoice
        self.coupon = coupon
        self.created = created
        self.createdBy = createdBy
        self.currency = currency
        self.discount = discount
        self.discountDisplay = discountDisplay
        self.discountInPayoutCurrency = discountInPayoutCurrency
        self.discountInPayoutCurrencyDisplay = discountInPayoutCurrencyDisplay
        self.expires = expires
        self.expirationDateDays = expirationDateDays
        self.fulfillmentTerm = fulfillmentTerm
        self.items = items
        self.name = name
        self.notes = notes
        self.netTermsDays = netTermsDays
        self.quoteUrl = quoteUrl
        self.recipient = recipient
        self.recipientAddress = recipientAddress
        self.siteId = siteId
        self.status = status
        self.statusHistory = statusHistory
        self.subtotal = subtotal
        self.subtotalDisplay = subtotalDisplay
        self.subtotalInPayoutCurrency = subtotalInPayoutCurrency
        self.subtotalInPayoutCurrencyDisplay = subtotalInPayoutCurrencyDisplay
        self.tags = tags
        self.tax = tax
        self.taxRate = taxRate
        self.taxType = taxType
        self.total = total
        self.totalDisplay = totalDisplay
        self.totalInPayoutCurrency = totalInPayoutCurrency
        self.totalInPayoutCurrencyDisplay = totalInPayoutCurrencyDisplay
        self.updated = updated
        self.taxId = taxId
        self.source = source
        self.sourceIp = sourceIp
        self.orderReference = orderReference
        self.isGrossTax = isGrossTax
        self.invoiceId = invoiceId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.buyerGenerated = try container.decodeIfPresent(Bool.self, forKey: .buyerGenerated)
        self.copyNotesToInvoice = try container.decodeIfPresent(Bool.self, forKey: .copyNotesToInvoice)
        self.coupon = try container.decodeNullableIfPresent(String.self, forKey: .coupon)
        self.created = try container.decodeIfPresent(Date.self, forKey: .created)
        self.createdBy = try container.decodeIfPresent(ListAllQuotesResponseEmbeddedQuotesItemCreatedBy.self, forKey: .createdBy)
        self.currency = try container.decodeIfPresent(String.self, forKey: .currency)
        self.discount = try container.decodeIfPresent(Double.self, forKey: .discount)
        self.discountDisplay = try container.decodeIfPresent(String.self, forKey: .discountDisplay)
        self.discountInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .discountInPayoutCurrency)
        self.discountInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .discountInPayoutCurrencyDisplay)
        self.expires = try container.decodeIfPresent(Date.self, forKey: .expires)
        self.expirationDateDays = try container.decodeIfPresent(Int.self, forKey: .expirationDateDays)
        self.fulfillmentTerm = try container.decodeIfPresent(ListAllQuotesResponseEmbeddedQuotesItemFulfillmentTerm.self, forKey: .fulfillmentTerm)
        self.items = try container.decodeIfPresent([ListAllQuotesResponseEmbeddedQuotesItemItemsItem].self, forKey: .items)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.notes = try container.decodeNullableIfPresent(String.self, forKey: .notes)
        self.netTermsDays = try container.decodeIfPresent(Int.self, forKey: .netTermsDays)
        self.quoteUrl = try container.decodeIfPresent(String.self, forKey: .quoteUrl)
        self.recipient = try container.decodeIfPresent(ListAllQuotesResponseEmbeddedQuotesItemRecipient.self, forKey: .recipient)
        self.recipientAddress = try container.decodeIfPresent(ListAllQuotesResponseEmbeddedQuotesItemRecipientAddress.self, forKey: .recipientAddress)
        self.siteId = try container.decodeIfPresent(String.self, forKey: .siteId)
        self.status = try container.decodeIfPresent(ListAllQuotesResponseEmbeddedQuotesItemStatus.self, forKey: .status)
        self.statusHistory = try container.decodeIfPresent([ListAllQuotesResponseEmbeddedQuotesItemStatusHistoryItem].self, forKey: .statusHistory)
        self.subtotal = try container.decodeIfPresent(Double.self, forKey: .subtotal)
        self.subtotalDisplay = try container.decodeIfPresent(String.self, forKey: .subtotalDisplay)
        self.subtotalInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .subtotalInPayoutCurrency)
        self.subtotalInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .subtotalInPayoutCurrencyDisplay)
        self.tags = try container.decodeIfPresent([ListAllQuotesResponseEmbeddedQuotesItemTagsItem].self, forKey: .tags)
        self.tax = try container.decodeIfPresent(Double.self, forKey: .tax)
        self.taxRate = try container.decodeIfPresent(Double.self, forKey: .taxRate)
        self.taxType = try container.decodeIfPresent(String.self, forKey: .taxType)
        self.total = try container.decodeIfPresent(Double.self, forKey: .total)
        self.totalDisplay = try container.decodeIfPresent(String.self, forKey: .totalDisplay)
        self.totalInPayoutCurrency = try container.decodeIfPresent(Double.self, forKey: .totalInPayoutCurrency)
        self.totalInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .totalInPayoutCurrencyDisplay)
        self.updated = try container.decodeIfPresent(Date.self, forKey: .updated)
        self.taxId = try container.decodeNullableIfPresent(String.self, forKey: .taxId)
        self.source = try container.decodeIfPresent(String.self, forKey: .source)
        self.sourceIp = try container.decodeNullableIfPresent(String.self, forKey: .sourceIp)
        self.orderReference = try container.decodeNullableIfPresent(String.self, forKey: .orderReference)
        self.isGrossTax = try container.decodeIfPresent(Bool.self, forKey: .isGrossTax)
        self.invoiceId = try container.decodeNullableIfPresent(String.self, forKey: .invoiceId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.buyerGenerated, forKey: .buyerGenerated)
        try container.encodeIfPresent(self.copyNotesToInvoice, forKey: .copyNotesToInvoice)
        try container.encodeNullableIfPresent(self.coupon, forKey: .coupon)
        try container.encodeIfPresent(self.created, forKey: .created)
        try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
        try container.encodeIfPresent(self.currency, forKey: .currency)
        try container.encodeIfPresent(self.discount, forKey: .discount)
        try container.encodeIfPresent(self.discountDisplay, forKey: .discountDisplay)
        try container.encodeIfPresent(self.discountInPayoutCurrency, forKey: .discountInPayoutCurrency)
        try container.encodeIfPresent(self.discountInPayoutCurrencyDisplay, forKey: .discountInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.expires, forKey: .expires)
        try container.encodeIfPresent(self.expirationDateDays, forKey: .expirationDateDays)
        try container.encodeIfPresent(self.fulfillmentTerm, forKey: .fulfillmentTerm)
        try container.encodeIfPresent(self.items, forKey: .items)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encodeNullableIfPresent(self.notes, forKey: .notes)
        try container.encodeIfPresent(self.netTermsDays, forKey: .netTermsDays)
        try container.encodeIfPresent(self.quoteUrl, forKey: .quoteUrl)
        try container.encodeIfPresent(self.recipient, forKey: .recipient)
        try container.encodeIfPresent(self.recipientAddress, forKey: .recipientAddress)
        try container.encodeIfPresent(self.siteId, forKey: .siteId)
        try container.encodeIfPresent(self.status, forKey: .status)
        try container.encodeIfPresent(self.statusHistory, forKey: .statusHistory)
        try container.encodeIfPresent(self.subtotal, forKey: .subtotal)
        try container.encodeIfPresent(self.subtotalDisplay, forKey: .subtotalDisplay)
        try container.encodeIfPresent(self.subtotalInPayoutCurrency, forKey: .subtotalInPayoutCurrency)
        try container.encodeIfPresent(self.subtotalInPayoutCurrencyDisplay, forKey: .subtotalInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.tags, forKey: .tags)
        try container.encodeIfPresent(self.tax, forKey: .tax)
        try container.encodeIfPresent(self.taxRate, forKey: .taxRate)
        try container.encodeIfPresent(self.taxType, forKey: .taxType)
        try container.encodeIfPresent(self.total, forKey: .total)
        try container.encodeIfPresent(self.totalDisplay, forKey: .totalDisplay)
        try container.encodeIfPresent(self.totalInPayoutCurrency, forKey: .totalInPayoutCurrency)
        try container.encodeIfPresent(self.totalInPayoutCurrencyDisplay, forKey: .totalInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.updated, forKey: .updated)
        try container.encodeNullableIfPresent(self.taxId, forKey: .taxId)
        try container.encodeIfPresent(self.source, forKey: .source)
        try container.encodeNullableIfPresent(self.sourceIp, forKey: .sourceIp)
        try container.encodeNullableIfPresent(self.orderReference, forKey: .orderReference)
        try container.encodeIfPresent(self.isGrossTax, forKey: .isGrossTax)
        try container.encodeNullableIfPresent(self.invoiceId, forKey: .invoiceId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case buyerGenerated
        case copyNotesToInvoice
        case coupon
        case created
        case createdBy
        case currency
        case discount
        case discountDisplay
        case discountInPayoutCurrency
        case discountInPayoutCurrencyDisplay
        case expires
        case expirationDateDays
        case fulfillmentTerm
        case items
        case name
        case notes
        case netTermsDays
        case quoteUrl
        case recipient
        case recipientAddress
        case siteId
        case status
        case statusHistory
        case subtotal
        case subtotalDisplay
        case subtotalInPayoutCurrency
        case subtotalInPayoutCurrencyDisplay
        case tags
        case tax
        case taxRate
        case taxType
        case total
        case totalDisplay
        case totalInPayoutCurrency
        case totalInPayoutCurrencyDisplay
        case updated
        case taxId
        case source
        case sourceIp = "sourceIP"
        case orderReference
        case isGrossTax
        case invoiceId
    }
}