import Foundation

/// The price for the trial period in different currencies. This is mandatory if `paidTrial` is true.
public struct CreateoneormorenewproductsRequestProductsItemPricingTrialPrice: Codable, Hashable, Sendable {
    /// Trial price in USD.
    public let usd: Double?
    /// Trial price in EUR.
    public let eur: Double?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        usd: Double? = nil,
        eur: Double? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.usd = usd
        self.eur = eur
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.usd = try container.decodeIfPresent(Double.self, forKey: .usd)
        self.eur = try container.decodeIfPresent(Double.self, forKey: .eur)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.usd, forKey: .usd)
        try container.encodeIfPresent(self.eur, forKey: .eur)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case usd = "USD"
        case eur = "EUR"
    }
}