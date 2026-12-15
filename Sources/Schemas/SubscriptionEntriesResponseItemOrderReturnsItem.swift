import Foundation

public struct SubscriptionEntriesResponseItemOrderReturnsItem: Codable, Hashable, Sendable {
    /// Return identifier for the order.
    public let `return`: String?
    /// Amount returned.
    public let amount: Float?
    /// Amount returned displayed in currency format.
    public let amountDisplay: String?
    /// Amount returned in payout currency.
    public let amountInPayoutCurrency: Float?
    /// Display format of the amount in payout currency.
    public let amountInPayoutCurrencyDisplay: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        return: String? = nil,
        amount: Float? = nil,
        amountDisplay: String? = nil,
        amountInPayoutCurrency: Float? = nil,
        amountInPayoutCurrencyDisplay: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.return = `return`
        self.amount = amount
        self.amountDisplay = amountDisplay
        self.amountInPayoutCurrency = amountInPayoutCurrency
        self.amountInPayoutCurrencyDisplay = amountInPayoutCurrencyDisplay
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.return = try container.decodeIfPresent(String.self, forKey: .return)
        self.amount = try container.decodeIfPresent(Float.self, forKey: .amount)
        self.amountDisplay = try container.decodeIfPresent(String.self, forKey: .amountDisplay)
        self.amountInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .amountInPayoutCurrency)
        self.amountInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .amountInPayoutCurrencyDisplay)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.return, forKey: .return)
        try container.encodeIfPresent(self.amount, forKey: .amount)
        try container.encodeIfPresent(self.amountDisplay, forKey: .amountDisplay)
        try container.encodeIfPresent(self.amountInPayoutCurrency, forKey: .amountInPayoutCurrency)
        try container.encodeIfPresent(self.amountInPayoutCurrencyDisplay, forKey: .amountInPayoutCurrencyDisplay)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case `return`
        case amount
        case amountDisplay
        case amountInPayoutCurrency
        case amountInPayoutCurrencyDisplay
    }
}