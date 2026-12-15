import Foundation

/// Embedded wrapper containing the quotes array.
public struct ListAllQuotesResponseEmbedded: Codable, Hashable, Sendable {
    /// Array of quote objects.
    public let quotes: [ListAllQuotesResponseEmbeddedQuotesItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        quotes: [ListAllQuotesResponseEmbeddedQuotesItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.quotes = quotes
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.quotes = try container.decodeIfPresent([ListAllQuotesResponseEmbeddedQuotesItem].self, forKey: .quotes)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.quotes, forKey: .quotes)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case quotes
    }
}