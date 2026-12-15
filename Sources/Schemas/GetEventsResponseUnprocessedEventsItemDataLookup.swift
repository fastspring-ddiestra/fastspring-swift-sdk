import Foundation

public struct GetEventsResponseUnprocessedEventsItemDataLookup: Codable, Hashable, Sendable {
    /// Lookup identifiers for the event.
    public let global: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        global: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.global = global
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.global = try container.decodeIfPresent(String.self, forKey: .global)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.global, forKey: .global)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case global
    }
}