import Foundation

public struct CreateoneormorenewproductsRequestProductsItem: Codable, Hashable, Sendable {
    /// The product path ID.
    public let product: String
    /// Display information for the product in different languages.
    public let display: CreateoneormorenewproductsRequestProductsItemDisplay
    /// Pricing details for the product.
    public let pricing: CreateoneormorenewproductsRequestProductsItemPricing
    /// A term used to highlight the product's special status or importance, such as its ranking or recognition (e.g., "Best Value", "Editor's Choice").
    public let badge: CreateoneormorenewproductsRequestProductsItemBadge?
    /// The rank or position of the product in a display or list, representing its relative importance or display priority.
    public let rank: Int?
    public let description: CreateoneormorenewproductsRequestProductsItemDescription?
    public let fulfillment: CreateoneormorenewproductsRequestProductsItemFulfillment?
    /// URL to the product image, which will be displayed on the product page.
    public let image: String?
    /// The format of the product.
    public let format: CreateoneormorenewproductsRequestProductsItemFormat?
    /// Stock Keeping Unit, a unique identifier for the product in the inventory system.
    public let sku: String?
    /// Additional custom attributes for the product, represented as key-value pairs.
    public let attributes: CreateoneormorenewproductsRequestProductsItemAttributes?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        product: String,
        display: CreateoneormorenewproductsRequestProductsItemDisplay,
        pricing: CreateoneormorenewproductsRequestProductsItemPricing,
        badge: CreateoneormorenewproductsRequestProductsItemBadge? = nil,
        rank: Int? = nil,
        description: CreateoneormorenewproductsRequestProductsItemDescription? = nil,
        fulfillment: CreateoneormorenewproductsRequestProductsItemFulfillment? = nil,
        image: String? = nil,
        format: CreateoneormorenewproductsRequestProductsItemFormat? = nil,
        sku: String? = nil,
        attributes: CreateoneormorenewproductsRequestProductsItemAttributes? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.product = product
        self.display = display
        self.pricing = pricing
        self.badge = badge
        self.rank = rank
        self.description = description
        self.fulfillment = fulfillment
        self.image = image
        self.format = format
        self.sku = sku
        self.attributes = attributes
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.product = try container.decode(String.self, forKey: .product)
        self.display = try container.decode(CreateoneormorenewproductsRequestProductsItemDisplay.self, forKey: .display)
        self.pricing = try container.decode(CreateoneormorenewproductsRequestProductsItemPricing.self, forKey: .pricing)
        self.badge = try container.decodeIfPresent(CreateoneormorenewproductsRequestProductsItemBadge.self, forKey: .badge)
        self.rank = try container.decodeIfPresent(Int.self, forKey: .rank)
        self.description = try container.decodeIfPresent(CreateoneormorenewproductsRequestProductsItemDescription.self, forKey: .description)
        self.fulfillment = try container.decodeIfPresent(CreateoneormorenewproductsRequestProductsItemFulfillment.self, forKey: .fulfillment)
        self.image = try container.decodeIfPresent(String.self, forKey: .image)
        self.format = try container.decodeIfPresent(CreateoneormorenewproductsRequestProductsItemFormat.self, forKey: .format)
        self.sku = try container.decodeIfPresent(String.self, forKey: .sku)
        self.attributes = try container.decodeIfPresent(CreateoneormorenewproductsRequestProductsItemAttributes.self, forKey: .attributes)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.product, forKey: .product)
        try container.encode(self.display, forKey: .display)
        try container.encode(self.pricing, forKey: .pricing)
        try container.encodeIfPresent(self.badge, forKey: .badge)
        try container.encodeIfPresent(self.rank, forKey: .rank)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encodeIfPresent(self.fulfillment, forKey: .fulfillment)
        try container.encodeIfPresent(self.image, forKey: .image)
        try container.encodeIfPresent(self.format, forKey: .format)
        try container.encodeIfPresent(self.sku, forKey: .sku)
        try container.encodeIfPresent(self.attributes, forKey: .attributes)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case product
        case display
        case pricing
        case badge
        case rank
        case description
        case fulfillment
        case image
        case format
        case sku
        case attributes
    }
}