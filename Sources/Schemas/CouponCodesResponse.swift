import Foundation

public struct CouponCodesResponse: Codable, Hashable, Sendable {
    /// Path identifier of the coupon.
    public let coupon: String?
    /// All coupon codes associated with the coupon.
    ///
    /// **Note:** Codes are normalized to uppercase on storage and are
    /// always returned in uppercase, regardless of the case used when
    /// they were submitted.
    public let codes: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        coupon: String? = nil,
        codes: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.coupon = coupon
        self.codes = codes
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.coupon = try container.decodeIfPresent(String.self, forKey: .coupon)
        self.codes = try container.decodeIfPresent([String].self, forKey: .codes)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.coupon, forKey: .coupon)
        try container.encodeIfPresent(self.codes, forKey: .codes)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case coupon
        case codes
    }
}