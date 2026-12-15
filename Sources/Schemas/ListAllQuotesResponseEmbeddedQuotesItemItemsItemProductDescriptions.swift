import Foundation

/// Localized display and summary of the product.
public struct ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptions: Codable, Hashable, Sendable {
    /// Localized display text.
    public let display: ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptionsDisplay?
    /// Localized summary text.
    public let summary: ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptionsSummary?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        display: ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptionsDisplay? = nil,
        summary: ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptionsSummary? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.display = display
        self.summary = summary
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.display = try container.decodeIfPresent(ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptionsDisplay.self, forKey: .display)
        self.summary = try container.decodeIfPresent(ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptionsSummary.self, forKey: .summary)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.display, forKey: .display)
        try container.encodeIfPresent(self.summary, forKey: .summary)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case display
        case summary
    }
}