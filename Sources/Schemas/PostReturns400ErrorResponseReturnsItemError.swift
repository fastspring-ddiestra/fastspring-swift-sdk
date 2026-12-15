import Foundation

/// Map of error codes (or field names) to human-readable messages.
public struct PostReturns400ErrorResponseReturnsItemError: Codable, Hashable, Sendable {
    /// Error message related to the order return request.
    public let product: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        product: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.product = product
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.product, forKey: .product)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case product
    }
}