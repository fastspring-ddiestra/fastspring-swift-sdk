import Foundation

public struct CreateoneormorenewproductsRequestProductsItemFulfillment: Codable, Hashable, Sendable {
    /// Post-order instructions for the fulfillment, in different languages.
    public let instructions: CreateoneormorenewproductsRequestProductsItemFulfillmentInstructions?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        instructions: CreateoneormorenewproductsRequestProductsItemFulfillmentInstructions? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.instructions = instructions
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.instructions = try container.decodeIfPresent(CreateoneormorenewproductsRequestProductsItemFulfillmentInstructions.self, forKey: .instructions)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.instructions, forKey: .instructions)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case instructions
    }
}