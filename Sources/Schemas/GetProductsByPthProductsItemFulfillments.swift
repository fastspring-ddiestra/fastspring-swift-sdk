import Foundation

/// Details of fulfillment for the offer.
public struct GetProductsByPthProductsItemFulfillments: Codable, Hashable, Sendable {
    /// Fulfillment data for a specific item.
    public let subAutoAddonFile0: GetProductsByPthProductsItemFulfillmentsSubAutoAddonFile0?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subAutoAddonFile0: GetProductsByPthProductsItemFulfillmentsSubAutoAddonFile0? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subAutoAddonFile0 = subAutoAddonFile0
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subAutoAddonFile0 = try container.decodeIfPresent(GetProductsByPthProductsItemFulfillmentsSubAutoAddonFile0.self, forKey: .subAutoAddonFile0)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.subAutoAddonFile0, forKey: .subAutoAddonFile0)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case subAutoAddonFile0 = "sub-auto-addon_file_0"
    }
}