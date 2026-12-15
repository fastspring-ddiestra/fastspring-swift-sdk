import Foundation

public struct CoTermGroupObjectSubscriptionsItem: Codable, Hashable, Sendable {
    /// The subscription ID.
    public let subscription: String?
    /// The status of the subscription within the group.
    public let status: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscription: String? = nil,
        status: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subscription = subscription
        self.status = status
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subscription = try container.decodeIfPresent(String.self, forKey: .subscription)
        self.status = try container.decodeIfPresent(String.self, forKey: .status)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.status, forKey: .status)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case subscription
        case status
    }
}