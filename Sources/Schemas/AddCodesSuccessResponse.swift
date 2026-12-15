import Foundation

public struct AddCodesSuccessResponse: Codable, Hashable, Sendable {
    /// Path identifier of the coupon the codes were added to.
    public let coupon: String?
    /// The codes as they were submitted in the request — echoed
    /// verbatim, including any case variation.
    ///
    /// **Code handling**
    ///
    /// - **Request echo, not stored state:** This array reflects the
    ///   request payload, not what was persisted. Codes are
    ///   normalized to uppercase on storage, and duplicates
    ///   (including case-insensitive duplicates) are silently
    ///   deduped. The response is not a reliable indicator of what
    ///   was actually stored.
    /// - **Verification:** Call `GET /coupons/{coupon_id}/codes`
    ///   after a write to confirm the stored codes.
    public let codes: [String]?
    /// `success`, or `error` when the operation failed. These errors return `200 OK` with the
    /// reason in `error`: always check `result`.
    public let result: AddCodesSuccessResponseResult?
    /// Why the operation failed. Present only when `result` is `error`.
    public let error: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        coupon: String? = nil,
        codes: [String]? = nil,
        result: AddCodesSuccessResponseResult? = nil,
        error: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.coupon = coupon
        self.codes = codes
        self.result = result
        self.error = error
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.coupon = try container.decodeIfPresent(String.self, forKey: .coupon)
        self.codes = try container.decodeIfPresent([String].self, forKey: .codes)
        self.result = try container.decodeIfPresent(AddCodesSuccessResponseResult.self, forKey: .result)
        self.error = try container.decodeIfPresent(String.self, forKey: .error)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.coupon, forKey: .coupon)
        try container.encodeIfPresent(self.codes, forKey: .codes)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.error, forKey: .error)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case coupon
        case codes
        case result
        case error
    }
}