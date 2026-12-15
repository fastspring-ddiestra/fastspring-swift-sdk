import Foundation

/// Details of a single item in the invoice.
public struct InvoiceItem: Codable, Hashable, Sendable {
    /// Unique identifier for the invoice item.
    public let id: String?
    /// ID of the original transaction item.
    public let acquisitionTransactionItemId: String?
    /// Display name of the item.
    public let display: String?
    /// ID of the parent invoice.
    public let invoiceId: String?
    /// ID of the parent item, if this is a child item.
    public let parentId: String?
    /// Array of any child items (usually empty).
    public let childItems: [String]?
    /// Format of the product (e.g., DIGITAL, PHYSICAL).
    public let productFormat: String?
    /// Catalog identifier or path for the product.
    public let productPath: String?
    /// Type of product (BASE, ADD-ON, etc).
    public let productType: String?
    /// Unit price of the item before tax.
    public let listPrice: Double?
    /// Free trial duration, if applicable.
    public let freeTrialPeriod: String?
    /// Subscription billing period (e.g., monthly).
    public let period: String?
    /// Number of billing periods.
    public let periodCount: Int?
    /// Date when the billing period ends.
    public let periodEndDate: Date?
    /// Price charged for this billing period.
    public let periodPrice: Double?
    /// Cost of shipping applied to this item.
    public let shippingPrice: Double?
    /// Item total before shipping and tax.
    public let totalPreShippingPrice: Double?
    /// Taxes applied to this item.
    public let itemTaxes: [InvoiceItemItemTaxesItem]?
    /// Whether this is a subscription item.
    public let subscription: Bool?
    /// If this item auto-renews.
    public let autoRenew: Bool?
    /// Whether this item is exempt from tax.
    public let taxExempt: Bool?
    /// Quantity of the product purchased.
    public let quantity: Int?
    /// Position of this item relative to others.
    public let siblingPosition: Int?
    /// Detailed description of the item.
    public let extendedItemDescription: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        acquisitionTransactionItemId: String? = nil,
        display: String? = nil,
        invoiceId: String? = nil,
        parentId: String? = nil,
        childItems: [String]? = nil,
        productFormat: String? = nil,
        productPath: String? = nil,
        productType: String? = nil,
        listPrice: Double? = nil,
        freeTrialPeriod: String? = nil,
        period: String? = nil,
        periodCount: Int? = nil,
        periodEndDate: Date? = nil,
        periodPrice: Double? = nil,
        shippingPrice: Double? = nil,
        totalPreShippingPrice: Double? = nil,
        itemTaxes: [InvoiceItemItemTaxesItem]? = nil,
        subscription: Bool? = nil,
        autoRenew: Bool? = nil,
        taxExempt: Bool? = nil,
        quantity: Int? = nil,
        siblingPosition: Int? = nil,
        extendedItemDescription: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.acquisitionTransactionItemId = acquisitionTransactionItemId
        self.display = display
        self.invoiceId = invoiceId
        self.parentId = parentId
        self.childItems = childItems
        self.productFormat = productFormat
        self.productPath = productPath
        self.productType = productType
        self.listPrice = listPrice
        self.freeTrialPeriod = freeTrialPeriod
        self.period = period
        self.periodCount = periodCount
        self.periodEndDate = periodEndDate
        self.periodPrice = periodPrice
        self.shippingPrice = shippingPrice
        self.totalPreShippingPrice = totalPreShippingPrice
        self.itemTaxes = itemTaxes
        self.subscription = subscription
        self.autoRenew = autoRenew
        self.taxExempt = taxExempt
        self.quantity = quantity
        self.siblingPosition = siblingPosition
        self.extendedItemDescription = extendedItemDescription
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.acquisitionTransactionItemId = try container.decodeIfPresent(String.self, forKey: .acquisitionTransactionItemId)
        self.display = try container.decodeIfPresent(String.self, forKey: .display)
        self.invoiceId = try container.decodeIfPresent(String.self, forKey: .invoiceId)
        self.parentId = try container.decodeIfPresent(String.self, forKey: .parentId)
        self.childItems = try container.decodeIfPresent([String].self, forKey: .childItems)
        self.productFormat = try container.decodeIfPresent(String.self, forKey: .productFormat)
        self.productPath = try container.decodeIfPresent(String.self, forKey: .productPath)
        self.productType = try container.decodeIfPresent(String.self, forKey: .productType)
        self.listPrice = try container.decodeIfPresent(Double.self, forKey: .listPrice)
        self.freeTrialPeriod = try container.decodeIfPresent(String.self, forKey: .freeTrialPeriod)
        self.period = try container.decodeIfPresent(String.self, forKey: .period)
        self.periodCount = try container.decodeIfPresent(Int.self, forKey: .periodCount)
        self.periodEndDate = try container.decodeIfPresent(Date.self, forKey: .periodEndDate)
        self.periodPrice = try container.decodeIfPresent(Double.self, forKey: .periodPrice)
        self.shippingPrice = try container.decodeIfPresent(Double.self, forKey: .shippingPrice)
        self.totalPreShippingPrice = try container.decodeIfPresent(Double.self, forKey: .totalPreShippingPrice)
        self.itemTaxes = try container.decodeIfPresent([InvoiceItemItemTaxesItem].self, forKey: .itemTaxes)
        self.subscription = try container.decodeIfPresent(Bool.self, forKey: .subscription)
        self.autoRenew = try container.decodeIfPresent(Bool.self, forKey: .autoRenew)
        self.taxExempt = try container.decodeIfPresent(Bool.self, forKey: .taxExempt)
        self.quantity = try container.decodeIfPresent(Int.self, forKey: .quantity)
        self.siblingPosition = try container.decodeIfPresent(Int.self, forKey: .siblingPosition)
        self.extendedItemDescription = try container.decodeIfPresent(String.self, forKey: .extendedItemDescription)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.acquisitionTransactionItemId, forKey: .acquisitionTransactionItemId)
        try container.encodeIfPresent(self.display, forKey: .display)
        try container.encodeIfPresent(self.invoiceId, forKey: .invoiceId)
        try container.encodeIfPresent(self.parentId, forKey: .parentId)
        try container.encodeIfPresent(self.childItems, forKey: .childItems)
        try container.encodeIfPresent(self.productFormat, forKey: .productFormat)
        try container.encodeIfPresent(self.productPath, forKey: .productPath)
        try container.encodeIfPresent(self.productType, forKey: .productType)
        try container.encodeIfPresent(self.listPrice, forKey: .listPrice)
        try container.encodeIfPresent(self.freeTrialPeriod, forKey: .freeTrialPeriod)
        try container.encodeIfPresent(self.period, forKey: .period)
        try container.encodeIfPresent(self.periodCount, forKey: .periodCount)
        try container.encodeIfPresent(self.periodEndDate, forKey: .periodEndDate)
        try container.encodeIfPresent(self.periodPrice, forKey: .periodPrice)
        try container.encodeIfPresent(self.shippingPrice, forKey: .shippingPrice)
        try container.encodeIfPresent(self.totalPreShippingPrice, forKey: .totalPreShippingPrice)
        try container.encodeIfPresent(self.itemTaxes, forKey: .itemTaxes)
        try container.encodeIfPresent(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.autoRenew, forKey: .autoRenew)
        try container.encodeIfPresent(self.taxExempt, forKey: .taxExempt)
        try container.encodeIfPresent(self.quantity, forKey: .quantity)
        try container.encodeIfPresent(self.siblingPosition, forKey: .siblingPosition)
        try container.encodeIfPresent(self.extendedItemDescription, forKey: .extendedItemDescription)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case acquisitionTransactionItemId
        case display
        case invoiceId
        case parentId
        case childItems
        case productFormat
        case productPath
        case productType
        case listPrice
        case freeTrialPeriod
        case period
        case periodCount
        case periodEndDate
        case periodPrice
        case shippingPrice
        case totalPreShippingPrice
        case itemTaxes
        case subscription
        case autoRenew
        case taxExempt
        case quantity
        case siblingPosition
        case extendedItemDescription
    }
}