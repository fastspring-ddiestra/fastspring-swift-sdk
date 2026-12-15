import Foundation

/// Response schema for reactivating a trial subscription.
public struct ConvertExpiredTrialWithoutPaymentMethodResponse: Codable, Hashable, Sendable {
    /// Unique identifier for the reactivation session.
    public let id: String?
    /// The currency used for the subscription.
    public let currency: String?
    /// Timestamp (in milliseconds) when the session expires.
    public let expires: Int64?
    /// Unique identifier for the order, if any.
    public let order: Nullable<String>?
    /// Unique identifier for the buyer's account.
    public let account: String?
    /// Subtotal amount for the subscription.
    public let subtotal: Float?
    /// List of items associated with the subscription.
    public let items: [ConvertExpiredTrialWithoutPaymentMethodResponseItemsItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        currency: String? = nil,
        expires: Int64? = nil,
        order: Nullable<String>? = nil,
        account: String? = nil,
        subtotal: Float? = nil,
        items: [ConvertExpiredTrialWithoutPaymentMethodResponseItemsItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.currency = currency
        self.expires = expires
        self.order = order
        self.account = account
        self.subtotal = subtotal
        self.items = items
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.currency = try container.decodeIfPresent(String.self, forKey: .currency)
        self.expires = try container.decodeIfPresent(Int64.self, forKey: .expires)
        self.order = try container.decodeNullableIfPresent(String.self, forKey: .order)
        self.account = try container.decodeIfPresent(String.self, forKey: .account)
        self.subtotal = try container.decodeIfPresent(Float.self, forKey: .subtotal)
        self.items = try container.decodeIfPresent([ConvertExpiredTrialWithoutPaymentMethodResponseItemsItem].self, forKey: .items)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.currency, forKey: .currency)
        try container.encodeIfPresent(self.expires, forKey: .expires)
        try container.encodeNullableIfPresent(self.order, forKey: .order)
        try container.encodeIfPresent(self.account, forKey: .account)
        try container.encodeIfPresent(self.subtotal, forKey: .subtotal)
        try container.encodeIfPresent(self.items, forKey: .items)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case currency
        case expires
        case order
        case account
        case subtotal
        case items
    }
}