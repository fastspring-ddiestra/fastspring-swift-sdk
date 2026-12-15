import Foundation

extension Requests {
    public struct UpdateKeySecretWebhooksRequest: Codable, Hashable, Sendable {
        /// The URL associated with the webhook endpoint.
        public let url: String
        /// The new HMAC secret key for signing webhook payloads.
        public let hmacSecret: String
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            url: String,
            hmacSecret: String,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.url = url
            self.hmacSecret = hmacSecret
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.url = try container.decode(String.self, forKey: .url)
            self.hmacSecret = try container.decode(String.self, forKey: .hmacSecret)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.url, forKey: .url)
            try container.encode(self.hmacSecret, forKey: .hmacSecret)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case url
            case hmacSecret
        }
    }
}