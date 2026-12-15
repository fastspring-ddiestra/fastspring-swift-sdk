import Foundation

public struct GetProductsByPthProductsItem: Codable, Hashable, Sendable {
    /// The product path ID.
    public let product: String?
    /// The parent product, if applicable.
    public let parent: String?
    /// Unique reference ID for the product in the app.
    public let productAppReference: String?
    /// Display information for the product in different languages.
    public let display: GetProductsByPthProductsItemDisplay?
    /// Description details for the product.
    public let description: GetProductsByPthProductsItemDescription?
    /// URL to the product image.
    public let image: String?
    /// Stock Keeping Unit, a unique identifier for the product in the inventory system.
    public let sku: String?
    /// Product badge label for display (e.g., Popular, Best Value)
    public let badge: Nullable<String>?
    /// Sort rank for product ordering within a group
    public let rank: Nullable<Int>?
    /// Custom key-value attributes
    public let attributes: [String: String]?
    /// Quantity-based discount tiers. Keys are quantity thresholds.
    public let quantityDiscounts: Nullable<[String: Nullable<Double>]>?
    /// Indicates whether a product is shown in the public catalog (public) or hidden from buyers (private).
    public let visibility: GetProductsByPthProductsItemVisibility?
    /// Indicates whether this product can be included in seller-generated quotes (true) or not (false).
    public let quotable: Bool?
    /// List of offers associated with the product.
    public let offers: [GetProductsByPthProductsItemOffersItem]?
    /// Details of fulfillment for the offer.
    public let fulfillments: GetProductsByPthProductsItemFulfillments?
    /// The format of the product.
    public let format: GetProductsByPthProductsItemFormat?
    /// Tax code for the product.
    public let taxcode: String?
    /// A description of the tax code.
    public let taxcodeDescription: String?
    /// Pricing details for the product.
    public let pricing: GetProductsByPthProductsItemPricing?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        product: String? = nil,
        parent: String? = nil,
        productAppReference: String? = nil,
        display: GetProductsByPthProductsItemDisplay? = nil,
        description: GetProductsByPthProductsItemDescription? = nil,
        image: String? = nil,
        sku: String? = nil,
        badge: Nullable<String>? = nil,
        rank: Nullable<Int>? = nil,
        attributes: [String: String]? = nil,
        quantityDiscounts: Nullable<[String: Nullable<Double>]>? = nil,
        visibility: GetProductsByPthProductsItemVisibility? = nil,
        quotable: Bool? = nil,
        offers: [GetProductsByPthProductsItemOffersItem]? = nil,
        fulfillments: GetProductsByPthProductsItemFulfillments? = nil,
        format: GetProductsByPthProductsItemFormat? = nil,
        taxcode: String? = nil,
        taxcodeDescription: String? = nil,
        pricing: GetProductsByPthProductsItemPricing? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.product = product
        self.parent = parent
        self.productAppReference = productAppReference
        self.display = display
        self.description = description
        self.image = image
        self.sku = sku
        self.badge = badge
        self.rank = rank
        self.attributes = attributes
        self.quantityDiscounts = quantityDiscounts
        self.visibility = visibility
        self.quotable = quotable
        self.offers = offers
        self.fulfillments = fulfillments
        self.format = format
        self.taxcode = taxcode
        self.taxcodeDescription = taxcodeDescription
        self.pricing = pricing
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.parent = try container.decodeIfPresent(String.self, forKey: .parent)
        self.productAppReference = try container.decodeIfPresent(String.self, forKey: .productAppReference)
        self.display = try container.decodeIfPresent(GetProductsByPthProductsItemDisplay.self, forKey: .display)
        self.description = try container.decodeIfPresent(GetProductsByPthProductsItemDescription.self, forKey: .description)
        self.image = try container.decodeIfPresent(String.self, forKey: .image)
        self.sku = try container.decodeIfPresent(String.self, forKey: .sku)
        self.badge = try container.decodeNullableIfPresent(String.self, forKey: .badge)
        self.rank = try container.decodeNullableIfPresent(Int.self, forKey: .rank)
        self.attributes = try container.decodeIfPresent([String: String].self, forKey: .attributes)
        self.quantityDiscounts = try container.decodeNullableIfPresent([String: Nullable<Double>].self, forKey: .quantityDiscounts)
        self.visibility = try container.decodeIfPresent(GetProductsByPthProductsItemVisibility.self, forKey: .visibility)
        self.quotable = try container.decodeIfPresent(Bool.self, forKey: .quotable)
        self.offers = try container.decodeIfPresent([GetProductsByPthProductsItemOffersItem].self, forKey: .offers)
        self.fulfillments = try container.decodeIfPresent(GetProductsByPthProductsItemFulfillments.self, forKey: .fulfillments)
        self.format = try container.decodeIfPresent(GetProductsByPthProductsItemFormat.self, forKey: .format)
        self.taxcode = try container.decodeIfPresent(String.self, forKey: .taxcode)
        self.taxcodeDescription = try container.decodeIfPresent(String.self, forKey: .taxcodeDescription)
        self.pricing = try container.decodeIfPresent(GetProductsByPthProductsItemPricing.self, forKey: .pricing)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeIfPresent(self.parent, forKey: .parent)
        try container.encodeIfPresent(self.productAppReference, forKey: .productAppReference)
        try container.encodeIfPresent(self.display, forKey: .display)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encodeIfPresent(self.image, forKey: .image)
        try container.encodeIfPresent(self.sku, forKey: .sku)
        try container.encodeNullableIfPresent(self.badge, forKey: .badge)
        try container.encodeNullableIfPresent(self.rank, forKey: .rank)
        try container.encodeIfPresent(self.attributes, forKey: .attributes)
        try container.encodeNullableIfPresent(self.quantityDiscounts, forKey: .quantityDiscounts)
        try container.encodeIfPresent(self.visibility, forKey: .visibility)
        try container.encodeIfPresent(self.quotable, forKey: .quotable)
        try container.encodeIfPresent(self.offers, forKey: .offers)
        try container.encodeIfPresent(self.fulfillments, forKey: .fulfillments)
        try container.encodeIfPresent(self.format, forKey: .format)
        try container.encodeIfPresent(self.taxcode, forKey: .taxcode)
        try container.encodeIfPresent(self.taxcodeDescription, forKey: .taxcodeDescription)
        try container.encodeIfPresent(self.pricing, forKey: .pricing)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case product
        case parent
        case productAppReference
        case display
        case description
        case image
        case sku
        case badge
        case rank
        case attributes
        case quantityDiscounts
        case visibility
        case quotable
        case offers
        case fulfillments
        case format
        case taxcode
        case taxcodeDescription
        case pricing
    }
}