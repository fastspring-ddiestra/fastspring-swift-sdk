import Foundation

public struct UpdateOrderTagsError400NotValidOrdersItem: Codable, Hashable, Sendable {
    /// The action performed by the API call.
    public let action: String?
    /// The unique order identifier.
    public let order: String?
    /// The outcome of the API request, indicating an error.
    public let result: String?
    public let error: UpdateOrderTagsError400NotValidOrdersItemError?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String? = nil,
        order: String? = nil,
        result: String? = nil,
        error: UpdateOrderTagsError400NotValidOrdersItemError? = nil,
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
        self.error = try container.decodeIfPresent(UpdateOrderTagsError400NotValidOrdersItemError.self, forKey: .error)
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