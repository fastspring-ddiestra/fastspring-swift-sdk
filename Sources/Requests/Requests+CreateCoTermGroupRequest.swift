import Foundation

extension Requests {
    public struct CreateCoTermGroupRequest: Codable, Hashable, Sendable {
        /// The ID of the account the subscriptions belong to.
        public let accountId: String
        /// Container for the group details.
        public let coTermGroup: CreateCoTermGroupRequestCoTermGroup
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            accountId: String,
            coTermGroup: CreateCoTermGroupRequestCoTermGroup,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.accountId = accountId
            self.coTermGroup = coTermGroup
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.accountId = try container.decode(String.self, forKey: .accountId)
            self.coTermGroup = try container.decode(CreateCoTermGroupRequestCoTermGroup.self, forKey: .coTermGroup)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.accountId, forKey: .accountId)
            try container.encode(self.coTermGroup, forKey: .coTermGroup)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case accountId
            case coTermGroup
        }
    }
}