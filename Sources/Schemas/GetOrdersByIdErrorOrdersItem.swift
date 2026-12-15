import Foundation

public struct GetOrdersByIdErrorOrdersItem: Codable, Hashable, Sendable {
    /// The action performed by the API on the order.
    public let action: String?
    /// Unique identifier for the order.
    public let order: String?
    /// The result of the action (e.g., success or error).
    public let result: String?
    /// Details of any errors encountered during the API call.
    public let error: GetOrdersByIdErrorOrdersItemError?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String? = nil,
        order: String? = nil,
        result: String? = nil,
        error: GetOrdersByIdErrorOrdersItemError? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.order = order
        self.result = result
        self.error = error
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.order = try container.decodeIfPresent(String.self, forKey: .order)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.error = try container.decodeIfPresent(GetOrdersByIdErrorOrdersItemError.self, forKey: .error)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.order, forKey: .order)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.error, forKey: .error)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case order
        case result
        case error
    }
}