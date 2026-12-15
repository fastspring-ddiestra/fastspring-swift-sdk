import Foundation

public struct PostRevenueSyncResponseReportItem: Codable, Hashable, Sendable {
    /// Name of the coupon applied on a given transaction.
    public let coupon: String?
    /// Name of the business as registered with FastSpring.
    public let companyName: String?
    /// The country name.
    public let countryName: String?
    /// The country code in 2-letter ISO format.
    public let countryIso: String?
    /// Indicates if a transaction has been returned. `true` if the transaction was returned, `false` otherwise.
    public let returnTrueFalse: Bool?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        coupon: String? = nil,
        companyName: String? = nil,
        countryName: String? = nil,
        countryIso: String? = nil,
        returnTrueFalse: Bool? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.coupon = coupon
        self.companyName = companyName
        self.countryName = countryName
        self.countryIso = countryIso
        self.returnTrueFalse = returnTrueFalse
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.coupon = try container.decodeIfPresent(String.self, forKey: .coupon)
        self.companyName = try container.decodeIfPresent(String.self, forKey: .companyName)
        self.countryName = try container.decodeIfPresent(String.self, forKey: .countryName)
        self.countryIso = try container.decodeIfPresent(String.self, forKey: .countryIso)
        self.returnTrueFalse = try container.decodeIfPresent(Bool.self, forKey: .returnTrueFalse)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.coupon, forKey: .coupon)
        try container.encodeIfPresent(self.companyName, forKey: .companyName)
        try container.encodeIfPresent(self.countryName, forKey: .countryName)
        try container.encodeIfPresent(self.countryIso, forKey: .countryIso)
        try container.encodeIfPresent(self.returnTrueFalse, forKey: .returnTrueFalse)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case coupon
        case companyName = "company_name"
        case countryName = "country_name"
        case countryIso = "country_iso"
        case returnTrueFalse = "return_true_false"
    }
}