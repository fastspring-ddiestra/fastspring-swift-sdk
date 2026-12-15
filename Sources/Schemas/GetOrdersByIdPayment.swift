import Foundation

/// Details about the transaction's payment method.
public struct GetOrdersByIdPayment: Codable, Hashable, Sendable {
    /// Payment method used for the order, such as "paypal", "amazon", "applepay", "creditcard", "kakaopay", "test", "bank", "alipay", "purchase-order", or "free".
    public let type: String?
    /// Appears when payment.type = creditcard. Type of credit or debit card used for the order, such as "visa", "mastercard", "amex", "discover", "jcb", "carteblanche", "dinersclub", or "unionpay".
    public let creditcard: String?
    /// Appears when payment.type = bank. Type of bank transfer used to pay for the order, such as "wire", "brazilwire", "ideal", "giropay", "sofort", "ecard", "sepa", or "alipay".
    public let cardEnding: String?
    /// Appears when payment.type = creditcard. Last four digits of the card number used for the order.
    public let bank: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        type: String? = nil,
        creditcard: String? = nil,
        cardEnding: String? = nil,
        bank: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.type = type
        self.creditcard = creditcard
        self.cardEnding = cardEnding
        self.bank = bank
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.decodeIfPresent(String.self, forKey: .type)
        self.creditcard = try container.decodeIfPresent(String.self, forKey: .creditcard)
        self.cardEnding = try container.decodeIfPresent(String.self, forKey: .cardEnding)
        self.bank = try container.decodeIfPresent(String.self, forKey: .bank)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.type, forKey: .type)
        try container.encodeIfPresent(self.creditcard, forKey: .creditcard)
        try container.encodeIfPresent(self.cardEnding, forKey: .cardEnding)
        try container.encodeIfPresent(self.bank, forKey: .bank)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
        case creditcard
        case cardEnding
        case bank
    }
}