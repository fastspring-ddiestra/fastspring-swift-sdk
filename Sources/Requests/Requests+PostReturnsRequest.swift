import Foundation

extension Requests {
    public struct PostReturnsRequest: Codable, Hashable, Sendable {
        public let returns: [PostReturnsRequestReturnsItem]
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            returns: [PostReturnsRequestReturnsItem],
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.returns = returns
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.returns = try container.decode([PostReturnsRequestReturnsItem].self, forKey: .returns)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.returns, forKey: .returns)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case returns
        }
    }
}