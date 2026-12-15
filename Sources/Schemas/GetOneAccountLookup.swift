import Foundation

public struct GetOneAccountLookup: Codable, Hashable, Sendable {
    /// A global lookup key used to retrieve account details dynamically from a static string.
    public let global: String?
    /// A custom lookup key used to retrieve account details dynamically from a static string.
    public let custom: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        global: String? = nil,
        custom: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.global = global
        self.custom = custom
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.global = try container.decodeIfPresent(String.self, forKey: .global)
        self.custom = try container.decodeIfPresent(String.self, forKey: .custom)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.global, forKey: .global)
        try container.encodeIfPresent(self.custom, forKey: .custom)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case global
        case custom
    }
}