import Foundation

/// Base price for the subscription in various currencies.
public struct UpdateSubscriptionsRequestSubscriptionsItemPricingPrice: Codable, Hashable, Sendable {
    /// Price in USD.
    public let usd: Double?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        usd: Double? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.usd = usd
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.usd = try container.decodeIfPresent(Double.self, forKey: .usd)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.usd, forKey: .usd)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case usd = "USD"
    }
}