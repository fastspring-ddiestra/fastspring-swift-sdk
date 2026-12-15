import Foundation

/// Per-currency flat discount amounts. Required when `type` is `flat`. All values must be greater than `0`.
public struct DiscountConfigAmount: Codable, Hashable, Sendable {
    /// US Dollar amount.
    public let usd: Float?
    /// Euro amount.
    public let eur: Float?
    /// British Pound amount.
    public let gbp: Float?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        usd: Float? = nil,
        eur: Float? = nil,
        gbp: Float? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.usd = usd
        self.eur = eur
        self.gbp = gbp
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.usd = try container.decodeIfPresent(Float.self, forKey: .usd)
        self.eur = try container.decodeIfPresent(Float.self, forKey: .eur)
        self.gbp = try container.decodeIfPresent(Float.self, forKey: .gbp)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.usd, forKey: .usd)
        try container.encodeIfPresent(self.eur, forKey: .eur)
        try container.encodeIfPresent(self.gbp, forKey: .gbp)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case usd = "USD"
        case eur = "EUR"
        case gbp = "GBP"
    }
}