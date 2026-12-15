import Foundation

public struct GetOrdersByIdError: Codable, Hashable, Sendable {
    /// List of order responses from the API.
    public let orders: [GetOrdersByIdErrorOrdersItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        orders: [GetOrdersByIdErrorOrdersItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.orders = orders
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.orders = try container.decodeIfPresent([GetOrdersByIdErrorOrdersItem].self, forKey: .orders)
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