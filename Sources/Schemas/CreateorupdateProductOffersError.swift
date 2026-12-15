import Foundation

public struct CreateorupdateProductOffersError: Codable, Hashable, Sendable {
    /// The product identifier.
    public let product: String?
    /// The action performed on the product.
    public let action: String?
    /// The result of the action (e.g., success or error).
    public let result: String?
    public let error: CreateorupdateProductOffersErrorError?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        product: String? = nil,
        action: String? = nil,
        result: String? = nil,
        error: CreateorupdateProductOffersErrorError? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.product = product
        self.action = action
        self.result = result
        self.error = error
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.error = try container.decodeIfPresent(CreateorupdateProductOffersErrorError.self, forKey: .error)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.error, forKey: .error)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case product
        case action
        case result
        case error
    }
}