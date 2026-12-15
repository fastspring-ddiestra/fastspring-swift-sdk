import Foundation

/// Details of the items in the proforma invoice.
public struct ProformaCreateInvoiceResponseItems: Codable, Hashable, Sendable {
    /// Unique identifier for the subscription.
    public let subscription: String?
    /// The product identifier code.
    public let product: String?
    /// The new quantity for the subscription.
    public let quantity: Int?
    /// Price details.
    public let price: ProformaCreateInvoiceResponseItemsPrice?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscription: String? = nil,
        product: String? = nil,
        quantity: Int? = nil,
        price: ProformaCreateInvoiceResponseItemsPrice? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subscription = subscription
        self.product = product
        self.quantity = quantity
        self.price = price
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subscription = try container.decodeIfPresent(String.self, forKey: .subscription)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.quantity = try container.decodeIfPresent(Int.self, forKey: .quantity)
        self.price = try container.decodeIfPresent(ProformaCreateInvoiceResponseItemsPrice.self, forKey: .price)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeIfPresent(self.quantity, forKey: .quantity)
        try container.encodeIfPresent(self.price, forKey: .price)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case subscription
        case product
        case quantity
        case price
    }
}