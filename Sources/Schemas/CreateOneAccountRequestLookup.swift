import Foundation

public struct CreateOneAccountRequestLookup: Codable, Hashable, Sendable {
    /// A custom lookup key used to retrieve account details dynamically from a static string. The string length must be greater than or equal to 4.
    public let custom: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        custom: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.custom = custom
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.custom = try container.decodeIfPresent(String.self, forKey: .custom)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.custom, forKey: .custom)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case custom
    }
}