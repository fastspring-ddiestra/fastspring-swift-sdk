import Foundation

extension Requests {
    public struct PauseSubscriptionRequest: Codable, Hashable, Sendable {
        /// Number of periods the subscription should be paused.
        public let pausePeriodCount: Int
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            pausePeriodCount: Int,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.pausePeriodCount = pausePeriodCount
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.pausePeriodCount = try container.decode(Int.self, forKey: .pausePeriodCount)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.pausePeriodCount, forKey: .pausePeriodCount)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case pausePeriodCount
        }
    }
}