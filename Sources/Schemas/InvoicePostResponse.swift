import Foundation

/// Full response returned when retrieving or creating an invoice.
public struct InvoicePostResponse: Codable, Hashable, Sendable {
    /// Unique identifier for the invoice.
    public let id: String?
    /// ID of the transaction that created the invoice.
    public let acquisitionTransactionId: String?
    /// Name of the company or user issuing the invoice.
    public let companyName: String?
    /// Date and time when the invoice was created. **Known API bug:** the create response returns a malformed value with no seconds field and no time zone (for example `2026-11-25T10:55:981`, minutes followed by milliseconds), so it is typed as a plain string instead of `date-time`.
    public let createdOn: String?
    /// ISO 4217 currency code.
    public let currency: String?
    /// Invoice due date.
    public let dueDate: Date?
    /// List of invoice line items.
    public let items: [InvoiceItem]?
    public let status: InvoiceStatus?
    /// Language used for invoice content.
    public let language: String?
    /// Secure token to view the invoice.
    public let invoiceSecret: String?
    public let invoiceType: InvoiceType?
    /// External reference for the order.
    public let orderReference: String?
    public let paymentReceiver: Contact?
    public let paymentReceiverAddress: Address?
    public let purchaser: Contact?
    public let purchaserAddress: Address?
    public let purchaserOrganization: Organization?
    public let receiver: Contact?
    public let receiverAddress: Address?
    public let receiverOrganization: Organization?
    /// Total shipping cost.
    public let shippingTotal: Double?
    /// Subtotal amount before tax and discounts.
    public let subTotal: Double?
    /// FastSpring site ID.
    public let siteId: String?
    /// Tax rate applied to the invoice.
    public let taxRate: Double?
    /// Type of tax applied.
    public let taxType: String?
    /// Final order value after taxes and discounts.
    public let totalOrderValue: Double?
    /// Total discounts applied to the invoice.
    public let totalDiscountValue: Double?
    /// Total tax applied to the invoice.
    public let totalTaxValue: Double?
    /// Invoice version number.
    public let version: String?
    /// Invoice notes for internal or customer reference.
    public let notes: String?
    /// Web URL to view the invoice.
    public let paymentInvoiceWebLink: String?
    /// Direct download URL for invoice PDF.
    public let paymentInvoicePdfLink: String?
    /// Payable session link for this invoice. The session remains valid until the expiration date, calculated as the payment due date plus the configured grace period. After expiration, the link is no longer payable, and a new session must be generated.
    public let paymentInvoiceWebPayLink: String?
    /// Currency used for invoice payment.
    public let paymentCurrencyCode: String?
    /// Order reference used in payment flow.
    public let paymentOrderReference: String?
    /// Business due date for the invoice. The invoice remains payable via the session until session expiration, which equals the payment due date plus the grace period. **Known API bug:** the API returns a malformed value with no seconds field and no time zone (for example `2026-11-17T00:00:000`, minutes followed by milliseconds), so it is typed as a plain string instead of `date-time`.
    public let paymentDueDate: String?
    public let paymentTotals: InvoiceTotals?
    /// Stringified JSON metadata tags attached to the invoice at creation. Returned verbatim in the POST response.
    public let tagsJson: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        acquisitionTransactionId: String? = nil,
        companyName: String? = nil,
        createdOn: String? = nil,
        currency: String? = nil,
        dueDate: Date? = nil,
        items: [InvoiceItem]? = nil,
        status: InvoiceStatus? = nil,
        language: String? = nil,
        invoiceSecret: String? = nil,
        invoiceType: InvoiceType? = nil,
        orderReference: String? = nil,
        paymentReceiver: Contact? = nil,
        paymentReceiverAddress: Address? = nil,
        purchaser: Contact? = nil,
        purchaserAddress: Address? = nil,
        purchaserOrganization: Organization? = nil,
        receiver: Contact? = nil,
        receiverAddress: Address? = nil,
        receiverOrganization: Organization? = nil,
        shippingTotal: Double? = nil,
        subTotal: Double? = nil,
        siteId: String? = nil,
        taxRate: Double? = nil,
        taxType: String? = nil,
        totalOrderValue: Double? = nil,
        totalDiscountValue: Double? = nil,
        totalTaxValue: Double? = nil,
        version: String? = nil,
        notes: String? = nil,
        paymentInvoiceWebLink: String? = nil,
        paymentInvoicePdfLink: String? = nil,
        paymentInvoiceWebPayLink: String? = nil,
        paymentCurrencyCode: String? = nil,
        paymentOrderReference: String? = nil,
        paymentDueDate: String? = nil,
        paymentTotals: InvoiceTotals? = nil,
        tagsJson: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.acquisitionTransactionId = acquisitionTransactionId
        self.companyName = companyName
        self.createdOn = createdOn
        self.currency = currency
        self.dueDate = dueDate
        self.items = items
        self.status = status
        self.language = language
        self.invoiceSecret = invoiceSecret
        self.invoiceType = invoiceType
        self.orderReference = orderReference
        self.paymentReceiver = paymentReceiver
        self.paymentReceiverAddress = paymentReceiverAddress
        self.purchaser = purchaser
        self.purchaserAddress = purchaserAddress
        self.purchaserOrganization = purchaserOrganization
        self.receiver = receiver
        self.receiverAddress = receiverAddress
        self.receiverOrganization = receiverOrganization
        self.shippingTotal = shippingTotal
        self.subTotal = subTotal
        self.siteId = siteId
        self.taxRate = taxRate
        self.taxType = taxType
        self.totalOrderValue = totalOrderValue
        self.totalDiscountValue = totalDiscountValue
        self.totalTaxValue = totalTaxValue
        self.version = version
        self.notes = notes
        self.paymentInvoiceWebLink = paymentInvoiceWebLink
        self.paymentInvoicePdfLink = paymentInvoicePdfLink
        self.paymentInvoiceWebPayLink = paymentInvoiceWebPayLink
        self.paymentCurrencyCode = paymentCurrencyCode
        self.paymentOrderReference = paymentOrderReference
        self.paymentDueDate = paymentDueDate
        self.paymentTotals = paymentTotals
        self.tagsJson = tagsJson
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.acquisitionTransactionId = try container.decodeIfPresent(String.self, forKey: .acquisitionTransactionId)
        self.companyName = try container.decodeIfPresent(String.self, forKey: .companyName)
        self.createdOn = try container.decodeIfPresent(String.self, forKey: .createdOn)
        self.currency = try container.decodeIfPresent(String.self, forKey: .currency)
        self.dueDate = try container.decodeIfPresent(Date.self, forKey: .dueDate)
        self.items = try container.decodeIfPresent([InvoiceItem].self, forKey: .items)
        self.status = try container.decodeIfPresent(InvoiceStatus.self, forKey: .status)
        self.language = try container.decodeIfPresent(String.self, forKey: .language)
        self.invoiceSecret = try container.decodeIfPresent(String.self, forKey: .invoiceSecret)
        self.invoiceType = try container.decodeIfPresent(InvoiceType.self, forKey: .invoiceType)
        self.orderReference = try container.decodeIfPresent(String.self, forKey: .orderReference)
        self.paymentReceiver = try container.decodeIfPresent(Contact.self, forKey: .paymentReceiver)
        self.paymentReceiverAddress = try container.decodeIfPresent(Address.self, forKey: .paymentReceiverAddress)
        self.purchaser = try container.decodeIfPresent(Contact.self, forKey: .purchaser)
        self.purchaserAddress = try container.decodeIfPresent(Address.self, forKey: .purchaserAddress)
        self.purchaserOrganization = try container.decodeIfPresent(Organization.self, forKey: .purchaserOrganization)
        self.receiver = try container.decodeIfPresent(Contact.self, forKey: .receiver)
        self.receiverAddress = try container.decodeIfPresent(Address.self, forKey: .receiverAddress)
        self.receiverOrganization = try container.decodeIfPresent(Organization.self, forKey: .receiverOrganization)
        self.shippingTotal = try container.decodeIfPresent(Double.self, forKey: .shippingTotal)
        self.subTotal = try container.decodeIfPresent(Double.self, forKey: .subTotal)
        self.siteId = try container.decodeIfPresent(String.self, forKey: .siteId)
        self.taxRate = try container.decodeIfPresent(Double.self, forKey: .taxRate)
        self.taxType = try container.decodeIfPresent(String.self, forKey: .taxType)
        self.totalOrderValue = try container.decodeIfPresent(Double.self, forKey: .totalOrderValue)
        self.totalDiscountValue = try container.decodeIfPresent(Double.self, forKey: .totalDiscountValue)
        self.totalTaxValue = try container.decodeIfPresent(Double.self, forKey: .totalTaxValue)
        self.version = try container.decodeIfPresent(String.self, forKey: .version)
        self.notes = try container.decodeIfPresent(String.self, forKey: .notes)
        self.paymentInvoiceWebLink = try container.decodeIfPresent(String.self, forKey: .paymentInvoiceWebLink)
        self.paymentInvoicePdfLink = try container.decodeIfPresent(String.self, forKey: .paymentInvoicePdfLink)
        self.paymentInvoiceWebPayLink = try container.decodeIfPresent(String.self, forKey: .paymentInvoiceWebPayLink)
        self.paymentCurrencyCode = try container.decodeIfPresent(String.self, forKey: .paymentCurrencyCode)
        self.paymentOrderReference = try container.decodeIfPresent(String.self, forKey: .paymentOrderReference)
        self.paymentDueDate = try container.decodeIfPresent(String.self, forKey: .paymentDueDate)
        self.paymentTotals = try container.decodeIfPresent(InvoiceTotals.self, forKey: .paymentTotals)
        self.tagsJson = try container.decodeIfPresent(String.self, forKey: .tagsJson)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.acquisitionTransactionId, forKey: .acquisitionTransactionId)
        try container.encodeIfPresent(self.companyName, forKey: .companyName)
        try container.encodeIfPresent(self.createdOn, forKey: .createdOn)
        try container.encodeIfPresent(self.currency, forKey: .currency)
        try container.encodeIfPresent(self.dueDate, forKey: .dueDate)
        try container.encodeIfPresent(self.items, forKey: .items)
        try container.encodeIfPresent(self.status, forKey: .status)
        try container.encodeIfPresent(self.language, forKey: .language)
        try container.encodeIfPresent(self.invoiceSecret, forKey: .invoiceSecret)
        try container.encodeIfPresent(self.invoiceType, forKey: .invoiceType)
        try container.encodeIfPresent(self.orderReference, forKey: .orderReference)
        try container.encodeIfPresent(self.paymentReceiver, forKey: .paymentReceiver)
        try container.encodeIfPresent(self.paymentReceiverAddress, forKey: .paymentReceiverAddress)
        try container.encodeIfPresent(self.purchaser, forKey: .purchaser)
        try container.encodeIfPresent(self.purchaserAddress, forKey: .purchaserAddress)
        try container.encodeIfPresent(self.purchaserOrganization, forKey: .purchaserOrganization)
        try container.encodeIfPresent(self.receiver, forKey: .receiver)
        try container.encodeIfPresent(self.receiverAddress, forKey: .receiverAddress)
        try container.encodeIfPresent(self.receiverOrganization, forKey: .receiverOrganization)
        try container.encodeIfPresent(self.shippingTotal, forKey: .shippingTotal)
        try container.encodeIfPresent(self.subTotal, forKey: .subTotal)
        try container.encodeIfPresent(self.siteId, forKey: .siteId)
        try container.encodeIfPresent(self.taxRate, forKey: .taxRate)
        try container.encodeIfPresent(self.taxType, forKey: .taxType)
        try container.encodeIfPresent(self.totalOrderValue, forKey: .totalOrderValue)
        try container.encodeIfPresent(self.totalDiscountValue, forKey: .totalDiscountValue)
        try container.encodeIfPresent(self.totalTaxValue, forKey: .totalTaxValue)
        try container.encodeIfPresent(self.version, forKey: .version)
        try container.encodeIfPresent(self.notes, forKey: .notes)
        try container.encodeIfPresent(self.paymentInvoiceWebLink, forKey: .paymentInvoiceWebLink)
        try container.encodeIfPresent(self.paymentInvoicePdfLink, forKey: .paymentInvoicePdfLink)
        try container.encodeIfPresent(self.paymentInvoiceWebPayLink, forKey: .paymentInvoiceWebPayLink)
        try container.encodeIfPresent(self.paymentCurrencyCode, forKey: .paymentCurrencyCode)
        try container.encodeIfPresent(self.paymentOrderReference, forKey: .paymentOrderReference)
        try container.encodeIfPresent(self.paymentDueDate, forKey: .paymentDueDate)
        try container.encodeIfPresent(self.paymentTotals, forKey: .paymentTotals)
        try container.encodeIfPresent(self.tagsJson, forKey: .tagsJson)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case acquisitionTransactionId
        case companyName
        case createdOn
        case currency
        case dueDate
        case items
        case status
        case language
        case invoiceSecret
        case invoiceType
        case orderReference
        case paymentReceiver
        case paymentReceiverAddress
        case purchaser
        case purchaserAddress
        case purchaserOrganization
        case receiver
        case receiverAddress
        case receiverOrganization
        case shippingTotal
        case subTotal
        case siteId
        case taxRate
        case taxType
        case totalOrderValue
        case totalDiscountValue
        case totalTaxValue
        case version
        case notes
        case paymentInvoiceWebLink
        case paymentInvoicePdfLink
        case paymentInvoiceWebPayLink
        case paymentCurrencyCode
        case paymentOrderReference
        case paymentDueDate
        case paymentTotals
        case tagsJson
    }
}