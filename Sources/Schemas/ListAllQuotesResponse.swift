import Foundation

public struct ListAllQuotesResponse: Codable, Hashable, Sendable {
    /// Embedded wrapper containing the quotes array.
    public let embedded: ListAllQuotesResponseEmbedded?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        embedded: ListAllQuotesResponseEmbedded? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.embedded = embedded
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.embedded = try container.decodeIfPresent(ListAllQuotesResponseEmbedded.self, forKey: .embedded)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.embedded, forKey: .embedded)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case embedded = "_embedded"
    }
}