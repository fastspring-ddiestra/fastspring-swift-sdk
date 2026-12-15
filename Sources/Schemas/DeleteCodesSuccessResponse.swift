import Foundation

public struct DeleteCodesSuccessResponse: Codable, Hashable, Sendable {
    /// Path identifier of the coupon whose codes were deleted.
    public let coupon: String?
    /// The codes that were deleted.
    public let codesDeleted: [String]?
    /// The operation performed.
    public let action: String?
    /// `success`, or `error` when the operation failed. These errors return `200 OK` with the
    /// reason in `error`: always check `result`.
    public let result: DeleteCodesSuccessResponseResult?
    /// Why the operation failed. Present only when `result` is `error`.
    public let error: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        coupon: String? = nil,
        codesDeleted: [String]? = nil,
        action: String? = nil,
        result: DeleteCodesSuccessResponseResult? = nil,
        error: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.coupon = coupon
        self.codesDeleted = codesDeleted
        self.action = action
        self.result = result
        self.error = error
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.coupon = try container.decodeIfPresent(String.self, forKey: .coupon)
        self.codesDeleted = try container.decodeIfPresent([String].self, forKey: .codesDeleted)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(DeleteCodesSuccessResponseResult.self, forKey: .result)
        self.error = try container.decodeIfPresent(String.self, forKey: .error)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.coupon, forKey: .coupon)
        try container.encodeIfPresent(self.codesDeleted, forKey: .codesDeleted)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.error, forKey: .error)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case coupon
        case codesDeleted = "codes deleted"
        case action
        case result
        case error
    }
}