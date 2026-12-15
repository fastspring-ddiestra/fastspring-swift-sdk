import Foundation

/// An account. `action` and `result` are only returned by Retrieve an account, not for the account objects in List all accounts.
public struct GetOneAccount: Codable, Hashable, Sendable {
    /// The unique account identifier.
    public let id: String
    /// The unique account identifier.
    public let account: String
    /// The action performed by the API call.
    public let action: String?
    public let contact: GetOneAccountContact?
    public let address: GetOneAccountAddress?
    /// Two-letter language code (<a href="https://en.wikipedia.org/wiki/List_of_ISO_639_language_codes">ISO 639</a>).
    public let language: String?
    /// Two-letter country code (<a href="https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2">ISO 3166-1 alpha-2</a>).
    public let country: String?
    public let lookup: GetOneAccountLookup?
    /// FastSpring account URL.
    public let url: String?
    public let payment: GetOneAccountPayment?
    /// Array of orders placed by the associated account ID. Each order is represented by a unique order ID.
    public let orders: [String]?
    /// Array of subscriptions added by the associated account ID. Each subscription is represented by a unique subscription ID.
    public let subscriptions: [String]?
    public let charges: [RetrieveCharges]?
    /// A boolean indicating whether an account includes a subscription or not.
    public let subscribed: Bool?
    /// Indicates that the request has succeeded or failed.
    public let result: String?
    /// Tax exemption details, optional.
    public let taxExemptionData: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        account: String,
        action: String? = nil,
        contact: GetOneAccountContact? = nil,
        address: GetOneAccountAddress? = nil,
        language: String? = nil,
        country: String? = nil,
        lookup: GetOneAccountLookup? = nil,
        url: String? = nil,
        payment: GetOneAccountPayment? = nil,
        orders: [String]? = nil,
        subscriptions: [String]? = nil,
        charges: [RetrieveCharges]? = nil,
        subscribed: Bool? = nil,
        result: String? = nil,
        taxExemptionData: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.account = account
        self.action = action
        self.contact = contact
        self.address = address
        self.language = language
        self.country = country
        self.lookup = lookup
        self.url = url
        self.payment = payment
        self.orders = orders
        self.subscriptions = subscriptions
        self.charges = charges
        self.subscribed = subscribed
        self.result = result
        self.taxExemptionData = taxExemptionData
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.account = try container.decode(String.self, forKey: .account)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.contact = try container.decodeIfPresent(GetOneAccountContact.self, forKey: .contact)
        self.address = try container.decodeIfPresent(GetOneAccountAddress.self, forKey: .address)
        self.language = try container.decodeIfPresent(String.self, forKey: .language)
        self.country = try container.decodeIfPresent(String.self, forKey: .country)
        self.lookup = try container.decodeIfPresent(GetOneAccountLookup.self, forKey: .lookup)
        self.url = try container.decodeIfPresent(String.self, forKey: .url)
        self.payment = try container.decodeIfPresent(GetOneAccountPayment.self, forKey: .payment)
        self.orders = try container.decodeIfPresent([String].self, forKey: .orders)
        self.subscriptions = try container.decodeIfPresent([String].self, forKey: .subscriptions)
        self.charges = try container.decodeIfPresent([RetrieveCharges].self, forKey: .charges)
        self.subscribed = try container.decodeIfPresent(Bool.self, forKey: .subscribed)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.taxExemptionData = try container.decodeIfPresent(String.self, forKey: .taxExemptionData)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.account, forKey: .account)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.contact, forKey: .contact)
        try container.encodeIfPresent(self.address, forKey: .address)
        try container.encodeIfPresent(self.language, forKey: .language)
        try container.encodeIfPresent(self.country, forKey: .country)
        try container.encodeIfPresent(self.lookup, forKey: .lookup)
        try container.encodeIfPresent(self.url, forKey: .url)
        try container.encodeIfPresent(self.payment, forKey: .payment)
        try container.encodeIfPresent(self.orders, forKey: .orders)
        try container.encodeIfPresent(self.subscriptions, forKey: .subscriptions)
        try container.encodeIfPresent(self.charges, forKey: .charges)
        try container.encodeIfPresent(self.subscribed, forKey: .subscribed)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.taxExemptionData, forKey: .taxExemptionData)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case account
        case action
        case contact
        case address
        case language
        case country
        case lookup
        case url
        case payment
        case orders
        case subscriptions
        case charges
        case subscribed
        case result
        case taxExemptionData
    }
}