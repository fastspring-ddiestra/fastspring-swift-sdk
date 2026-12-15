import Foundation

/// Discount applied to a subscription.
public struct DiscountApplied: Codable, Hashable, Sendable {
    /// Type of discount (e.g., "VOLUME_PERCENT_OFF").
    public let discountType: String?
    /// How long (in intervals) this discount is valid.
    public let discountDuration: Int?
    /// Path or identifier for this discount.
    public let discountPath: String?
    /// Discount amount per unit in base currency.
    public let discountUnitAmount: Double?
    /// Discount percentage applied.
    public let discountPercent: Double?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        discountType: String? = nil,
        discountDuration: Int? = nil,
        discountPath: String? = nil,
        discountUnitAmount: Double? = nil,
        discountPercent: Double? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.discountType = discountType
        self.discountDuration = discountDuration
        self.discountPath = discountPath
        self.discountUnitAmount = discountUnitAmount
        self.discountPercent = discountPercent
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.discountType = try container.decodeIfPresent(String.self, forKey: .discountType)
        self.discountDuration = try container.decodeIfPresent(Int.self, forKey: .discountDuration)
        self.discountPath = try container.decodeIfPresent(String.self, forKey: .discountPath)
        self.discountUnitAmount = try container.decodeIfPresent(Double.self, forKey: .discountUnitAmount)
        self.discountPercent = try container.decodeIfPresent(Double.self, forKey: .discountPercent)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.discountType, forKey: .discountType)
        try container.encodeIfPresent(self.discountDuration, forKey: .discountDuration)
        try container.encodeIfPresent(self.discountPath, forKey: .discountPath)
        try container.encodeIfPresent(self.discountUnitAmount, forKey: .discountUnitAmount)
        try container.encodeIfPresent(self.discountPercent, forKey: .discountPercent)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case discountType
        case discountDuration
        case discountPath
        case discountUnitAmount
        case discountPercent
    }
}