import Foundation

public struct InvoiceRequestInvoiceItemsItem: Codable, Hashable, Sendable {
    /// Product identifier or catalog path.
    public let productPath: String
    /// Number of units purchased.
    public let quantity: Int
    /// Stock Keeping Unit (SKU) identifier.
    public let sku: String?
    /// Whether to use pricing from the catalog.
    public let useCatalogPricing: Bool
    /// Display name override for this item.
    public let display: String?
    /// Short description of the item.
    public let summary: String?
    /// Additional descriptive text displayed below the corresponding line item on the invoice. Useful for including custom details, disclaimers, or item-specific notes that appear directly beneath the product entry.
    public let extendedItemDescription: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        productPath: String,
        quantity: Int,
        sku: String? = nil,
        useCatalogPricing: Bool,
        display: String? = nil,
        summary: String? = nil,
        extendedItemDescription: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.productPath = productPath
        self.quantity = quantity
        self.sku = sku
        self.useCatalogPricing = useCatalogPricing
        self.display = display
        self.summary = summary
        self.extendedItemDescription = extendedItemDescription
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.productPath = try container.decode(String.self, forKey: .productPath)
        self.quantity = try container.decode(Int.self, forKey: .quantity)
        self.sku = try container.decodeIfPresent(String.self, forKey: .sku)
        self.useCatalogPricing = try container.decode(Bool.self, forKey: .useCatalogPricing)
        self.display = try container.decodeIfPresent(String.self, forKey: .display)
        self.summary = try container.decodeIfPresent(String.self, forKey: .summary)
        self.extendedItemDescription = try container.decodeIfPresent(String.self, forKey: .extendedItemDescription)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.productPath, forKey: .productPath)
        try container.encode(self.quantity, forKey: .quantity)
        try container.encodeIfPresent(self.sku, forKey: .sku)
        try container.encode(self.useCatalogPricing, forKey: .useCatalogPricing)
        try container.encodeIfPresent(self.display, forKey: .display)
        try container.encodeIfPresent(self.summary, forKey: .summary)
        try container.encodeIfPresent(self.extendedItemDescription, forKey: .extendedItemDescription)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case productPath
        case quantity
        case sku
        case useCatalogPricing
        case display
        case summary
        case extendedItemDescription
    }
}