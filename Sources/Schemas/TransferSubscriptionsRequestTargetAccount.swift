import Foundation

public struct TransferSubscriptionsRequestTargetAccount: Codable, Hashable, Sendable {
    /// Email address for the target account owner.
    public let email: String
    public let account: TransferSubscriptionsRequestTargetAccountAccount
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        email: String,
        account: TransferSubscriptionsRequestTargetAccountAccount,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.email = email
        self.account = account
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.email = try container.decode(String.self, forKey: .email)
        self.account = try container.decode(TransferSubscriptionsRequestTargetAccountAccount.self, forKey: .account)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.email, forKey: .email)
        try container.encode(self.account, forKey: .account)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case email
        case account
    }
}