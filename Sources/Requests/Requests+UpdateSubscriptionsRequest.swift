import Foundation

extension Requests {
    public struct UpdateSubscriptionsRequest: Codable, Hashable, Sendable {
        /// List of subscription changes to apply.
        public let subscriptions: [UpdateSubscriptionsRequestSubscriptionsItem]
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            subscriptions: [UpdateSubscriptionsRequestSubscriptionsItem],
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.subscriptions = subscriptions
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.subscriptions = try container.decode([UpdateSubscriptionsRequestSubscriptionsItem].self, forKey: .subscriptions)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.subscriptions, forKey: .subscriptions)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case subscriptions
        }
    }
}