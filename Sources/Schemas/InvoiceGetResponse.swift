import Foundation

/// Full response returned when retrieving an existing invoice by ID.
public struct InvoiceGetResponse: Codable, Hashable, Sendable {
    /// Unique identifier for the invoice.
    public let id: String?
    /// Identifier of the acquisition transaction.
    public let acquisitionTransactionId: String?
    /// ID of the return transaction, if applicable.
    public let acquisitionReturnTransactionId: Nullable<String>?
    /// Bank instructions for manual payment (if any).
    public let bankPaymentInstruction: Nullable<String>?
    /// Company that owns the invoice.
    public let companyName: String?
    /// Timestamp of when the invoice was created. **Known API bug:** the API returns a malformed value with no seconds field and no time zone (for example `2026-11-17T15:37:882`, minutes followed by milliseconds), so it is typed as a plain string instead of `date-time`.
    public let createdOn: String?
    /// ISO 4217 currency code.
    public let currency: String?
    /// Optional reference code from the customer.
    public let customerReference: Nullable<String>?
    /// Due date for the invoice. **Known API bug:** the API returns a malformed value with no seconds field and no time zone (for example `2026-12-17T00:00:000`, minutes followed by milliseconds), so it is typed as a plain string instead of `date-time`.
    public let dueDate: String?
    /// EGUI number for tax compliance (if applicable).
    public let eguiNumber: Nullable<String>?
    /// List of items in the invoice.
    public let items: [InvoiceItem]?
    public let status: InvoiceStatus?
    /// Language code used for the invoice.
    public let language: String?
    /// The type of order, if specified.
    public let invoiceOrderType: Nullable<String>?
    /// Secure token for viewing the invoice.
    public let invoiceSecret: String?
    public let invoiceType: InvoiceType?
    /// Net terms in days, if defined.
    public let netTermsDays: Nullable<Int>?
    /// Indicates the invoice's approval mechanism.
    public let orderApprovalType: Nullable<String>?
    /// Indicates if the order is resumable.
    public let orderIsResumable: Nullable<Bool>?
    /// Human-readable reference for the order.
    public let orderReference: String?
    /// Date payment was received according to rfc3339 https://www.rfc-editor.org/rfc/rfc3339#section-5.6.
    public let paymentDate: Nullable<Date>?
    public let paymentReceiverAddress: Address?
    public let paymentReceiver: Contact?
    public let purchaser: Contact?
    public let purchaserAddress: Address?
    public let purchaserOrganization: Organization?
    public let receiver: Contact?
    public let receiverAddress: Address?
    public let receiverOrganization: Organization?
    /// List of any refunds applied to the invoice.
    public let refunds: [String]?
    /// Date a reminder was sent (if applicable).
    public let reminderDate: Nullable<Date>?
    /// Total shipping cost.
    public let shippingTotal: Double?
    /// Subtotal before tax and discounts.
    public let subTotal: Double?
    /// FastSpring site identifier.
    public let siteId: String?
    /// Main URL for the site.
    public let siteMainUrl: Nullable<String>?
    /// Support email address for the store.
    public let siteSupportEmail: Nullable<String>?
    /// Tax exemption ID (if applicable).
    public let taxExemptionId: Nullable<String>?
    /// Tax rate applied to the invoice.
    public let taxRate: Double?
    /// Type of tax applied to the invoice.
    public let taxType: String?
    /// Final amount due for the order.
    public let totalOrderValue: Double?
    /// Total discount amount.
    public let totalDiscountValue: Double?
    /// Total price before any discounting.
    public let totalListPriceValue: Nullable<Double>?
    /// Total tax amount applied.
    public let totalTaxValue: Double?
    /// Timestamp for when the invoice was last updated.
    public let updatedOn: Nullable<Date>?
    /// Version of the invoice schema.
    public let version: String?
    /// Freeform notes for the invoice.
    public let notes: String?
    /// Stringified JSON metadata tags attached to the invoice. Returned in GET responses if set at creation.
    public let tagsJson: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        acquisitionTransactionId: String? = nil,
        acquisitionReturnTransactionId: Nullable<String>? = nil,
        bankPaymentInstruction: Nullable<String>? = nil,
        companyName: String? = nil,
        createdOn: String? = nil,
        currency: String? = nil,
        customerReference: Nullable<String>? = nil,
        dueDate: String? = nil,
        eguiNumber: Nullable<String>? = nil,
        items: [InvoiceItem]? = nil,
        status: InvoiceStatus? = nil,
        language: String? = nil,
        invoiceOrderType: Nullable<String>? = nil,
        invoiceSecret: String? = nil,
        invoiceType: InvoiceType? = nil,
        netTermsDays: Nullable<Int>? = nil,
        orderApprovalType: Nullable<String>? = nil,
        orderIsResumable: Nullable<Bool>? = nil,
        orderReference: String? = nil,
        paymentDate: Nullable<Date>? = nil,
        paymentReceiverAddress: Address? = nil,
        paymentReceiver: Contact? = nil,
        purchaser: Contact? = nil,
        purchaserAddress: Address? = nil,
        purchaserOrganization: Organization? = nil,
        receiver: Contact? = nil,
        receiverAddress: Address? = nil,
        receiverOrganization: Organization? = nil,
        refunds: [String]? = nil,
        reminderDate: Nullable<Date>? = nil,
        shippingTotal: Double? = nil,
        subTotal: Double? = nil,
        siteId: String? = nil,
        siteMainUrl: Nullable<String>? = nil,
        siteSupportEmail: Nullable<String>? = nil,
        taxExemptionId: Nullable<String>? = nil,
        taxRate: Double? = nil,
        taxType: String? = nil,
        totalOrderValue: Double? = nil,
        totalDiscountValue: Double? = nil,
        totalListPriceValue: Nullable<Double>? = nil,
        totalTaxValue: Double? = nil,
        updatedOn: Nullable<Date>? = nil,
        version: String? = nil,
        notes: String? = nil,
        tagsJson: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.acquisitionTransactionId = acquisitionTransactionId
        self.acquisitionReturnTransactionId = acquisitionReturnTransactionId
        self.bankPaymentInstruction = bankPaymentInstruction
        self.companyName = companyName
        self.createdOn = createdOn
        self.currency = currency
        self.customerReference = customerReference
        self.dueDate = dueDate
        self.eguiNumber = eguiNumber
        self.items = items
        self.status = status
        self.language = language
        self.invoiceOrderType = invoiceOrderType
        self.invoiceSecret = invoiceSecret
        self.invoiceType = invoiceType
        self.netTermsDays = netTermsDays
        self.orderApprovalType = orderApprovalType
        self.orderIsResumable = orderIsResumable
        self.orderReference = orderReference
        self.paymentDate = paymentDate
        self.paymentReceiverAddress = paymentReceiverAddress
        self.paymentReceiver = paymentReceiver
        self.purchaser = purchaser
        self.purchaserAddress = purchaserAddress
        self.purchaserOrganization = purchaserOrganization
        self.receiver = receiver
        self.receiverAddress = receiverAddress
        self.receiverOrganization = receiverOrganization
        self.refunds = refunds
        self.reminderDate = reminderDate
        self.shippingTotal = shippingTotal
        self.subTotal = subTotal
        self.siteId = siteId
        self.siteMainUrl = siteMainUrl
        self.siteSupportEmail = siteSupportEmail
        self.taxExemptionId = taxExemptionId
        self.taxRate = taxRate
        self.taxType = taxType
        self.totalOrderValue = totalOrderValue
        self.totalDiscountValue = totalDiscountValue
        self.totalListPriceValue = totalListPriceValue
        self.totalTaxValue = totalTaxValue
        self.updatedOn = updatedOn
        self.version = version
        self.notes = notes
        self.tagsJson = tagsJson
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.acquisitionTransactionId = try container.decodeIfPresent(String.self, forKey: .acquisitionTransactionId)
        self.acquisitionReturnTransactionId = try container.decodeNullableIfPresent(String.self, forKey: .acquisitionReturnTransactionId)
        self.bankPaymentInstruction = try container.decodeNullableIfPresent(String.self, forKey: .bankPaymentInstruction)
        self.companyName = try container.decodeIfPresent(String.self, forKey: .companyName)
        self.createdOn = try container.decodeIfPresent(String.self, forKey: .createdOn)
        self.currency = try container.decodeIfPresent(String.self, forKey: .currency)
        self.customerReference = try container.decodeNullableIfPresent(String.self, forKey: .customerReference)
        self.dueDate = try container.decodeIfPresent(String.self, forKey: .dueDate)
        self.eguiNumber = try container.decodeNullableIfPresent(String.self, forKey: .eguiNumber)
        self.items = try container.decodeIfPresent([InvoiceItem].self, forKey: .items)
        self.status = try container.decodeIfPresent(InvoiceStatus.self, forKey: .status)
        self.language = try container.decodeIfPresent(String.self, forKey: .language)
        self.invoiceOrderType = try container.decodeNullableIfPresent(String.self, forKey: .invoiceOrderType)
        self.invoiceSecret = try container.decodeIfPresent(String.self, forKey: .invoiceSecret)
        self.invoiceType = try container.decodeIfPresent(InvoiceType.self, forKey: .invoiceType)
        self.netTermsDays = try container.decodeNullableIfPresent(Int.self, forKey: .netTermsDays)
        self.orderApprovalType = try container.decodeNullableIfPresent(String.self, forKey: .orderApprovalType)
        self.orderIsResumable = try container.decodeNullableIfPresent(Bool.self, forKey: .orderIsResumable)
        self.orderReference = try container.decodeIfPresent(String.self, forKey: .orderReference)
        self.paymentDate = try container.decodeNullableIfPresent(Date.self, forKey: .paymentDate)
        self.paymentReceiverAddress = try container.decodeIfPresent(Address.self, forKey: .paymentReceiverAddress)
        self.paymentReceiver = try container.decodeIfPresent(Contact.self, forKey: .paymentReceiver)
        self.purchaser = try container.decodeIfPresent(Contact.self, forKey: .purchaser)
        self.purchaserAddress = try container.decodeIfPresent(Address.self, forKey: .purchaserAddress)
        self.purchaserOrganization = try container.decodeIfPresent(Organization.self, forKey: .purchaserOrganization)
        self.receiver = try container.decodeIfPresent(Contact.self, forKey: .receiver)
        self.receiverAddress = try container.decodeIfPresent(Address.self, forKey: .receiverAddress)
        self.receiverOrganization = try container.decodeIfPresent(Organization.self, forKey: .receiverOrganization)
        self.refunds = try container.decodeIfPresent([String].self, forKey: .refunds)
        self.reminderDate = try container.decodeNullableIfPresent(Date.self, forKey: .reminderDate)
        self.shippingTotal = try container.decodeIfPresent(Double.self, forKey: .shippingTotal)
        self.subTotal = try container.decodeIfPresent(Double.self, forKey: .subTotal)
        self.siteId = try container.decodeIfPresent(String.self, forKey: .siteId)
        self.siteMainUrl = try container.decodeNullableIfPresent(String.self, forKey: .siteMainUrl)
        self.siteSupportEmail = try container.decodeNullableIfPresent(String.self, forKey: .siteSupportEmail)
        self.taxExemptionId = try container.decodeNullableIfPresent(String.self, forKey: .taxExemptionId)
        self.taxRate = try container.decodeIfPresent(Double.self, forKey: .taxRate)
        self.taxType = try container.decodeIfPresent(String.self, forKey: .taxType)
        self.totalOrderValue = try container.decodeIfPresent(Double.self, forKey: .totalOrderValue)
        self.totalDiscountValue = try container.decodeIfPresent(Double.self, forKey: .totalDiscountValue)
        self.totalListPriceValue = try container.decodeNullableIfPresent(Double.self, forKey: .totalListPriceValue)
        self.totalTaxValue = try container.decodeIfPresent(Double.self, forKey: .totalTaxValue)
        self.updatedOn = try container.decodeNullableIfPresent(Date.self, forKey: .updatedOn)
        self.version = try container.decodeIfPresent(String.self, forKey: .version)
        self.notes = try container.decodeIfPresent(String.self, forKey: .notes)
        self.tagsJson = try container.decodeIfPresent(String.self, forKey: .tagsJson)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.acquisitionTransactionId, forKey: .acquisitionTransactionId)
        try container.encodeNullableIfPresent(self.acquisitionReturnTransactionId, forKey: .acquisitionReturnTransactionId)
        try container.encodeNullableIfPresent(self.bankPaymentInstruction, forKey: .bankPaymentInstruction)
        try container.encodeIfPresent(self.companyName, forKey: .companyName)
        try container.encodeIfPresent(self.createdOn, forKey: .createdOn)
        try container.encodeIfPresent(self.currency, forKey: .currency)
        try container.encodeNullableIfPresent(self.customerReference, forKey: .customerReference)
        try container.encodeIfPresent(self.dueDate, forKey: .dueDate)
        try container.encodeNullableIfPresent(self.eguiNumber, forKey: .eguiNumber)
        try container.encodeIfPresent(self.items, forKey: .items)
        try container.encodeIfPresent(self.status, forKey: .status)
        try container.encodeIfPresent(self.language, forKey: .language)
        try container.encodeNullableIfPresent(self.invoiceOrderType, forKey: .invoiceOrderType)
        try container.encodeIfPresent(self.invoiceSecret, forKey: .invoiceSecret)
        try container.encodeIfPresent(self.invoiceType, forKey: .invoiceType)
        try container.encodeNullableIfPresent(self.netTermsDays, forKey: .netTermsDays)
        try container.encodeNullableIfPresent(self.orderApprovalType, forKey: .orderApprovalType)
        try container.encodeNullableIfPresent(self.orderIsResumable, forKey: .orderIsResumable)
        try container.encodeIfPresent(self.orderReference, forKey: .orderReference)
        try container.encodeNullableIfPresent(self.paymentDate, forKey: .paymentDate)
        try container.encodeIfPresent(self.paymentReceiverAddress, forKey: .paymentReceiverAddress)
        try container.encodeIfPresent(self.paymentReceiver, forKey: .paymentReceiver)
        try container.encodeIfPresent(self.purchaser, forKey: .purchaser)
        try container.encodeIfPresent(self.purchaserAddress, forKey: .purchaserAddress)
        try container.encodeIfPresent(self.purchaserOrganization, forKey: .purchaserOrganization)
        try container.encodeIfPresent(self.receiver, forKey: .receiver)
        try container.encodeIfPresent(self.receiverAddress, forKey: .receiverAddress)
        try container.encodeIfPresent(self.receiverOrganization, forKey: .receiverOrganization)
        try container.encodeIfPresent(self.refunds, forKey: .refunds)
        try container.encodeNullableIfPresent(self.reminderDate, forKey: .reminderDate)
        try container.encodeIfPresent(self.shippingTotal, forKey: .shippingTotal)
        try container.encodeIfPresent(self.subTotal, forKey: .subTotal)
        try container.encodeIfPresent(self.siteId, forKey: .siteId)
        try container.encodeNullableIfPresent(self.siteMainUrl, forKey: .siteMainUrl)
        try container.encodeNullableIfPresent(self.siteSupportEmail, forKey: .siteSupportEmail)
        try container.encodeNullableIfPresent(self.taxExemptionId, forKey: .taxExemptionId)
        try container.encodeIfPresent(self.taxRate, forKey: .taxRate)
        try container.encodeIfPresent(self.taxType, forKey: .taxType)
        try container.encodeIfPresent(self.totalOrderValue, forKey: .totalOrderValue)
        try container.encodeIfPresent(self.totalDiscountValue, forKey: .totalDiscountValue)
        try container.encodeNullableIfPresent(self.totalListPriceValue, forKey: .totalListPriceValue)
        try container.encodeIfPresent(self.totalTaxValue, forKey: .totalTaxValue)
        try container.encodeNullableIfPresent(self.updatedOn, forKey: .updatedOn)
        try container.encodeIfPresent(self.version, forKey: .version)
        try container.encodeIfPresent(self.notes, forKey: .notes)
        try container.encodeIfPresent(self.tagsJson, forKey: .tagsJson)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case acquisitionTransactionId
        case acquisitionReturnTransactionId
        case bankPaymentInstruction
        case companyName
        case createdOn
        case currency
        case customerReference
        case dueDate
        case eguiNumber
        case items
        case status
        case language
        case invoiceOrderType
        case invoiceSecret
        case invoiceType
        case netTermsDays
        case orderApprovalType
        case orderIsResumable
        case orderReference
        case paymentDate
        case paymentReceiverAddress
        case paymentReceiver
        case purchaser
        case purchaserAddress
        case purchaserOrganization
        case receiver
        case receiverAddress
        case receiverOrganization
        case refunds
        case reminderDate
        case shippingTotal
        case subTotal
        case siteId
        case siteMainUrl
        case siteSupportEmail
        case taxExemptionId
        case taxRate
        case taxType
        case totalOrderValue
        case totalDiscountValue
        case totalListPriceValue
        case totalTaxValue
        case updatedOn
        case version
        case notes
        case tagsJson
    }
}