import Foundation

/// Details of the generated proforma invoice.
public struct ProformaCreateInvoiceResponseInvoice: Codable, Hashable, Sendable {
    /// The invoice ID.
    public let id: String?
    /// The subscription ID.
    public let subscription: String?
    /// The product identifier.
    public let product: String?
    /// The new quantity for the subscription.
    public let quantity: Int?
    /// Total price of the subscription.
    public let totalPrice: ProformaCreateInvoiceResponseInvoiceTotalPrice?
    /// Indicates if the invoice is prorated.
    public let prorated: Bool?
    /// Language of the proforma invoice.
    public let language: String?
    /// Timestamp when the invoice was created.
    public let createdAt: Date?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        subscription: String? = nil,
        product: String? = nil,
        quantity: Int? = nil,
        totalPrice: ProformaCreateInvoiceResponseInvoiceTotalPrice? = nil,
        prorated: Bool? = nil,
        language: String? = nil,
        createdAt: Date? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.subscription = subscription
        self.product = product
        self.quantity = quantity
        self.totalPrice = totalPrice
        self.prorated = prorated
        self.language = language
        self.createdAt = createdAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.subscription = try container.decodeIfPresent(String.self, forKey: .subscription)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.quantity = try container.decodeIfPresent(Int.self, forKey: .quantity)
        self.totalPrice = try container.decodeIfPresent(ProformaCreateInvoiceResponseInvoiceTotalPrice.self, forKey: .totalPrice)
        self.prorated = try container.decodeIfPresent(Bool.self, forKey: .prorated)
        self.language = try container.decodeIfPresent(String.self, forKey: .language)
        self.createdAt = try container.decodeIfPresent(Date.self, forKey: .createdAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeIfPresent(self.quantity, forKey: .quantity)
        try container.encodeIfPresent(self.totalPrice, forKey: .totalPrice)
        try container.encodeIfPresent(self.prorated, forKey: .prorated)
        try container.encodeIfPresent(self.language, forKey: .language)
        try container.encodeIfPresent(self.createdAt, forKey: .createdAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case subscription
        case product
        case quantity
        case totalPrice = "total_price"
        case prorated
        case language
        case createdAt = "created_at"
    }
}