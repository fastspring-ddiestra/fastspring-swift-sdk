import Foundation

public struct TransferSubscriptionSuccessResponseFailedSubscriptionsItem: Codable, Hashable, Sendable {
    /// The ID of the subscription that could not be transferred.
    public let subscriptionId: String?
    /// Human-readable explanation of why the transfer failed.
    public let errorMessage: String?
    /// Machine-readable code categorizing the failure reason.
    public let errorCode: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscriptionId: String? = nil,
        errorMessage: String? = nil,
        errorCode: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subscriptionId = subscriptionId
        self.errorMessage = errorMessage
        self.errorCode = errorCode
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subscriptionId = try container.decodeIfPresent(String.self, forKey: .subscriptionId)
        self.errorMessage = try container.decodeIfPresent(String.self, forKey: .errorMessage)
        self.errorCode = try container.decodeIfPresent(String.self, forKey: .errorCode)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.subscriptionId, forKey: .subscriptionId)
        try container.encodeIfPresent(self.errorMessage, forKey: .errorMessage)
        try container.encodeIfPresent(self.errorCode, forKey: .errorCode)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case subscriptionId
        case errorMessage
        case errorCode
    }
}