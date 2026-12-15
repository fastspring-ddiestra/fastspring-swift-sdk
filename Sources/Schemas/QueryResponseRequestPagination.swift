import Foundation

public struct QueryResponseRequestPagination: Codable, Hashable, Sendable {
    /// Max number of records to return per page.
    public let limit: Int
    /// Number of records to skip before returning results.
    public let offset: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        limit: Int,
        offset: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.limit = limit
        self.offset = offset
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.limit = try container.decode(Int.self, forKey: .limit)
        self.offset = try container.decode(Int.self, forKey: .offset)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.limit, forKey: .limit)
        try container.encode(self.offset, forKey: .offset)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case limit
        case offset
    }
}