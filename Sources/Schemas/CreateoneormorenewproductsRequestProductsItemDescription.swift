import Foundation

public struct CreateoneormorenewproductsRequestProductsItemDescription: Codable, Hashable, Sendable {
    /// A brief summary of the product.
    public let summary: CreateoneormorenewproductsRequestProductsItemDescriptionSummary?
    /// A call to action related to the product, prompting the customer to take an action (e.g., purchase, learn more).
    public let action: CreateoneormorenewproductsRequestProductsItemDescriptionAction?
    /// A full detailed description of the product, often used for more in-depth product information.
    public let full: CreateoneormorenewproductsRequestProductsItemDescriptionFull?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        summary: CreateoneormorenewproductsRequestProductsItemDescriptionSummary? = nil,
        action: CreateoneormorenewproductsRequestProductsItemDescriptionAction? = nil,
        full: CreateoneormorenewproductsRequestProductsItemDescriptionFull? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.summary = summary
        self.action = action
        self.full = full
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.summary = try container.decodeIfPresent(CreateoneormorenewproductsRequestProductsItemDescriptionSummary.self, forKey: .summary)
        self.action = try container.decodeIfPresent(CreateoneormorenewproductsRequestProductsItemDescriptionAction.self, forKey: .action)
        self.full = try container.decodeIfPresent(CreateoneormorenewproductsRequestProductsItemDescriptionFull.self, forKey: .full)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.summary, forKey: .summary)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.full, forKey: .full)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case summary
        case action
        case full
    }
}