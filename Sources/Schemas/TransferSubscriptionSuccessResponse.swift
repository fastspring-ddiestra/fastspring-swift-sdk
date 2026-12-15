import Foundation

public struct TransferSubscriptionSuccessResponse: Codable, Hashable, Sendable {
    /// HTTP status code indicating the result of the transfer operation.
    public let status: String?
    /// Unique identifier of the site where the subscriptions reside.
    public let siteId: String?
    /// Unique identifier of the account from which subscriptions were transferred.
    public let sourceAccountId: String?
    /// Unique identifier of the account to which subscriptions were transferred.
    public let targetAccountId: String?
    /// List of subscription IDs that were successfully transferred.
    public let transferredSubscriptions: [String]?
    /// Details of any subscriptions that failed to transfer.
    public let failedSubscriptions: [TransferSubscriptionSuccessResponseFailedSubscriptionsItem]?
    /// List of subscription IDs still associated with the source account after the transfer.
    public let remainingSubscriptions: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        status: String? = nil,
        siteId: String? = nil,
        sourceAccountId: String? = nil,
        targetAccountId: String? = nil,
        transferredSubscriptions: [String]? = nil,
        failedSubscriptions: [TransferSubscriptionSuccessResponseFailedSubscriptionsItem]? = nil,
        remainingSubscriptions: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.status = status
        self.siteId = siteId
        self.sourceAccountId = sourceAccountId
        self.targetAccountId = targetAccountId
        self.transferredSubscriptions = transferredSubscriptions
        self.failedSubscriptions = failedSubscriptions
        self.remainingSubscriptions = remainingSubscriptions
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.status = try container.decodeIfPresent(String.self, forKey: .status)
        self.siteId = try container.decodeIfPresent(String.self, forKey: .siteId)
        self.sourceAccountId = try container.decodeIfPresent(String.self, forKey: .sourceAccountId)
        self.targetAccountId = try container.decodeIfPresent(String.self, forKey: .targetAccountId)
        self.transferredSubscriptions = try container.decodeIfPresent([String].self, forKey: .transferredSubscriptions)
        self.failedSubscriptions = try container.decodeIfPresent([TransferSubscriptionSuccessResponseFailedSubscriptionsItem].self, forKey: .failedSubscriptions)
        self.remainingSubscriptions = try container.decodeIfPresent([String].self, forKey: .remainingSubscriptions)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.status, forKey: .status)
        try container.encodeIfPresent(self.siteId, forKey: .siteId)
        try container.encodeIfPresent(self.sourceAccountId, forKey: .sourceAccountId)
        try container.encodeIfPresent(self.targetAccountId, forKey: .targetAccountId)
        try container.encodeIfPresent(self.transferredSubscriptions, forKey: .transferredSubscriptions)
        try container.encodeIfPresent(self.failedSubscriptions, forKey: .failedSubscriptions)
        try container.encodeIfPresent(self.remainingSubscriptions, forKey: .remainingSubscriptions)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case status
        case siteId
        case sourceAccountId
        case targetAccountId
        case transferredSubscriptions
        case failedSubscriptions
        case remainingSubscriptions
    }
}