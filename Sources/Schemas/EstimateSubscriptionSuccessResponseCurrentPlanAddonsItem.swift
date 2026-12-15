import Foundation

public struct EstimateSubscriptionSuccessResponseCurrentPlanAddonsItem: Codable, Hashable, Sendable {
    /// The product path of the add-on.
    public let product: String?
    /// The quantity of the add-on.
    public let quantity: Int?
    /// Pricing details of the add-on.
    public let pricing: EstimateSubscriptionSuccessResponseCurrentPlanAddonsItemPricing?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        product: String? = nil,
        quantity: Int? = nil,
        pricing: EstimateSubscriptionSuccessResponseCurrentPlanAddonsItemPricing? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.product = product
        self.quantity = quantity
        self.pricing = pricing
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.quantity = try container.decodeIfPresent(Int.self, forKey: .quantity)
        self.pricing = try container.decodeIfPresent(EstimateSubscriptionSuccessResponseCurrentPlanAddonsItemPricing.self, forKey: .pricing)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeIfPresent(self.quantity, forKey: .quantity)
        try container.encodeIfPresent(self.pricing, forKey: .pricing)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case product
        case quantity
        case pricing
    }
}