import Foundation

public struct PostReturnsResponse: Codable, Hashable, Sendable {
    public let returns: [PostReturnsResponseReturnsItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        returns: [PostReturnsResponseReturnsItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.returns = returns
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.returns = try container.decodeIfPresent([PostReturnsResponseReturnsItem].self, forKey: .returns)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.returns, forKey: .returns)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case returns
    }
}