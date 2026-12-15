import Foundation

public struct UpdateOrderTagsResponse: Codable, Hashable, Sendable {
    public let orders: [UpdateOrderTagsResponseOrdersItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        orders: [UpdateOrderTagsResponseOrdersItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.orders = orders
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.orders = try container.decodeIfPresent([UpdateOrderTagsResponseOrdersItem].self, forKey: .orders)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.orders, forKey: .orders)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case orders
    }
}