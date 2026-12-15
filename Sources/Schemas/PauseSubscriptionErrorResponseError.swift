import Foundation

/// Details about the error that occurred.
public struct PauseSubscriptionErrorResponseError: Codable, Hashable, Sendable {
    /// Error message specific to the pause subscription action.
    public let subscriptionsPause: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscriptionsPause: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subscriptionsPause = subscriptionsPause
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subscriptionsPause = try container.decodeIfPresent(String.self, forKey: .subscriptionsPause)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.subscriptionsPause, forKey: .subscriptionsPause)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case subscriptionsPause = "subscriptions.pause"
    }
}