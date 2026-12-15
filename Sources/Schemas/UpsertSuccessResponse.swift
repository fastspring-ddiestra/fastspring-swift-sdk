import Foundation

public struct UpsertSuccessResponse: Codable, Hashable, Sendable {
    /// Path identifier of the coupon that was created or updated.
    public let coupon: String?
    /// Indicates whether the coupon was created or updated. Use this field to determine which operation was performed.
    public let action: UpsertSuccessResponseAction?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        coupon: String? = nil,
        action: UpsertSuccessResponseAction? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.coupon = coupon
        self.action = action
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.coupon = try container.decodeIfPresent(String.self, forKey: .coupon)
        self.action = try container.decodeIfPresent(UpsertSuccessResponseAction.self, forKey: .action)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.coupon, forKey: .coupon)
        try container.encodeIfPresent(self.action, forKey: .action)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case coupon
        case action
    }
}