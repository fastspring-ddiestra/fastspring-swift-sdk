import Foundation

public struct GetProductsOffersErrorResponse400ProductsItem: Codable, Hashable, Sendable {
    /// The action performed to retrieve the offers.
    public let action: String?
    /// The product path ID.
    public let product: String?
    /// The result of the action (e.g., success or error).
    public let result: String?
    public let error: GetProductsOffersErrorResponse400ProductsItemError?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String? = nil,
        product: String? = nil,
        result: String? = nil,
        error: GetProductsOffersErrorResponse400ProductsItemError? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.product = product
        self.result = result
        self.error = error
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.error = try container.decodeIfPresent(GetProductsOffersErrorResponse400ProductsItemError.self, forKey: .error)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.error, forKey: .error)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case product
        case result
        case error
    }
}