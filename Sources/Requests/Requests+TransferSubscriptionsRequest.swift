import Foundation

extension Requests {
    public struct TransferSubscriptionsRequest: Codable, Hashable, Sendable {
        /// Email address of the user initiating the transfer.
        public let initiatedBy: String
        /// Identifier of the account that currently owns the subscriptions to transfer.
        public let sourceAccountId: String
        public let targetAccount: TransferSubscriptionsRequestTargetAccount
        /// List of subscription IDs to be transferred.
        public let subscriptions: [String]
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            initiatedBy: String,
            sourceAccountId: String,
            targetAccount: TransferSubscriptionsRequestTargetAccount,
            subscriptions: [String],
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.initiatedBy = initiatedBy
            self.sourceAccountId = sourceAccountId
            self.targetAccount = targetAccount
            self.subscriptions = subscriptions
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.initiatedBy = try container.decode(String.self, forKey: .initiatedBy)
            self.sourceAccountId = try container.decode(String.self, forKey: .sourceAccountId)
            self.targetAccount = try container.decode(TransferSubscriptionsRequestTargetAccount.self, forKey: .targetAccount)
            self.subscriptions = try container.decode([String].self, forKey: .subscriptions)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.initiatedBy, forKey: .initiatedBy)
            try container.encode(self.sourceAccountId, forKey: .sourceAccountId)
            try container.encode(self.targetAccount, forKey: .targetAccount)
            try container.encode(self.subscriptions, forKey: .subscriptions)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case initiatedBy
            case sourceAccountId
            case targetAccount
            case subscriptions
        }
    }
}