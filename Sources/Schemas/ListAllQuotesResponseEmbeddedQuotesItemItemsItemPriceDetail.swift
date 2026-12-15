import Foundation

/// Detailed breakdown of the item's pricing.
public struct ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetail: Codable, Hashable, Sendable {
    /// Identifier or path for this item's pricing context.
    public let path: String?
    /// Quantity used for this price detail.
    public let quantity: Int?
    /// Array of plan objects associated with pricing.
    public let plans: [ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        path: String? = nil,
        quantity: Int? = nil,
        plans: [ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.path = path
        self.quantity = quantity
        self.plans = plans
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.path = try container.decodeIfPresent(String.self, forKey: .path)
        self.quantity = try container.decodeIfPresent(Int.self, forKey: .quantity)
        self.plans = try container.decodeIfPresent([ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItem].self, forKey: .plans)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.path, forKey: .path)
        try container.encodeIfPresent(self.quantity, forKey: .quantity)
        try container.encodeIfPresent(self.plans, forKey: .plans)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case path
        case quantity
        case plans
    }
}