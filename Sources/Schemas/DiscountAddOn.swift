import Foundation

/// Discount applied to a subscription, note: it is a bit different from DiscountApplied.
public struct DiscountAddOn: Codable, Hashable, Sendable {
    /// Indicates if the discount is applied immediately.
    public let applyDiscountImmediately: Bool?
    /// Path to the discount source, either product path or coupon code.
    public let discountPath: String?
    /// Duration of the discount in billing periods. Null if indefinite.
    public let discountDuration: String?
    /// Percentage value of the discount.
    public let percentValue: Float?
    /// Fixed amount discount value.
    public let discountValue: Float?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        applyDiscountImmediately: Bool? = nil,
        discountPath: String? = nil,
        discountDuration: String? = nil,
        percentValue: Float? = nil,
        discountValue: Float? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.applyDiscountImmediately = applyDiscountImmediately
        self.discountPath = discountPath
        self.discountDuration = discountDuration
        self.percentValue = percentValue
        self.discountValue = discountValue
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.applyDiscountImmediately = try container.decodeIfPresent(Bool.self, forKey: .applyDiscountImmediately)
        self.discountPath = try container.decodeIfPresent(String.self, forKey: .discountPath)
        self.discountDuration = try container.decodeIfPresent(String.self, forKey: .discountDuration)
        self.percentValue = try container.decodeIfPresent(Float.self, forKey: .percentValue)
        self.discountValue = try container.decodeIfPresent(Float.self, forKey: .discountValue)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.applyDiscountImmediately, forKey: .applyDiscountImmediately)
        try container.encodeIfPresent(self.discountPath, forKey: .discountPath)
        try container.encodeIfPresent(self.discountDuration, forKey: .discountDuration)
        try container.encodeIfPresent(self.percentValue, forKey: .percentValue)
        try container.encodeIfPresent(self.discountValue, forKey: .discountValue)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case applyDiscountImmediately
        case discountPath
        case discountDuration
        case percentValue
        case discountValue
    }
}