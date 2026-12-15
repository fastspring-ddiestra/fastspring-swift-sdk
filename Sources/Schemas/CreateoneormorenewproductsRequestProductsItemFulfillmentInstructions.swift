import Foundation

/// Post-order instructions for the fulfillment, in different languages.
public struct CreateoneormorenewproductsRequestProductsItemFulfillmentInstructions: Codable, Hashable, Sendable {
    /// Fulfillment instructions in English, such as shipping or handling information.
    public let en: String?
    /// Fulfillment instructions in Spanish.
    public let es: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        en: String? = nil,
        es: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.en = en
        self.es = es
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.en = try container.decodeIfPresent(String.self, forKey: .en)
        self.es = try container.decodeIfPresent(String.self, forKey: .es)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.en, forKey: .en)
        try container.encodeIfPresent(self.es, forKey: .es)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case en
        case es
    }
}