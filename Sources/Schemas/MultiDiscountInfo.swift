import Foundation

public struct MultiDiscountInfo: Codable, Hashable, Sendable {
    /// Indicates whether this coupon uses a multi-tier discount configuration.
    public let hasMultipleDiscounts: Bool?
    /// Array of multi-tier discount configurations. Populated only when `hasMultipleDiscounts` is `true`.
    public let discounts: [MultiDiscountTier]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        hasMultipleDiscounts: Bool? = nil,
        discounts: [MultiDiscountTier]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.hasMultipleDiscounts = hasMultipleDiscounts
        self.discounts = discounts
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.hasMultipleDiscounts = try container.decodeIfPresent(Bool.self, forKey: .hasMultipleDiscounts)
        self.discounts = try container.decodeIfPresent([MultiDiscountTier].self, forKey: .discounts)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.hasMultipleDiscounts, forKey: .hasMultipleDiscounts)
        try container.encodeIfPresent(self.discounts, forKey: .discounts)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case hasMultipleDiscounts
        case discounts
    }
}