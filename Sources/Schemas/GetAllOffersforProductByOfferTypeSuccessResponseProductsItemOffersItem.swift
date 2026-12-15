import Foundation

public struct GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItem: Codable, Hashable, Sendable {
    /// The type of offer.
    public let type: GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItemType?
    public let display: GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItemDisplay?
    public let items: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        type: GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItemType? = nil,
        display: GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItemDisplay? = nil,
        items: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.type = type
        self.display = display
        self.items = items
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.decodeIfPresent(GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItemType.self, forKey: .type)
        self.display = try container.decodeIfPresent(GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItemDisplay.self, forKey: .display)
        self.items = try container.decodeIfPresent([String].self, forKey: .items)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.type, forKey: .type)
        try container.encodeIfPresent(self.display, forKey: .display)
        try container.encodeIfPresent(self.items, forKey: .items)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
        case display
        case items
    }
}