import Foundation

/// Details about the error encountered.
public struct ConvertSubscriptionErrorResponseError: Codable, Hashable, Sendable {
    /// Why the subscription couldn't be converted.
    public let subscriptionConvert: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscriptionConvert: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subscriptionConvert = subscriptionConvert
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subscriptionConvert = try container.decodeIfPresent(String.self, forKey: .subscriptionConvert)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.subscriptionConvert, forKey: .subscriptionConvert)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case subscriptionConvert = "subscription.convert"
    }
}