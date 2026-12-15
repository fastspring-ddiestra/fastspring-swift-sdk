import Foundation

extension Requests {
    public struct CreateorupdateProductOffersRequest: Codable, Hashable, Sendable {
        public let products: [CreateorupdateProductOffersRequestProductsItem]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            products: [CreateorupdateProductOffersRequestProductsItem]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.products = products
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.products = try container.decodeIfPresent([CreateorupdateProductOffersRequestProductsItem].self, forKey: .products)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.products, forKey: .products)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case products
        }
    }
}