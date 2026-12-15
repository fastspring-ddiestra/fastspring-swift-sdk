import Foundation

public struct ListCouponsResponse: Codable, Hashable, Sendable {
    /// Array of coupon path identifiers.
    public let coupons: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        coupons: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.coupons = coupons
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.coupons = try container.decodeIfPresent([String].self, forKey: .coupons)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.coupons, forKey: .coupons)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case coupons
    }
}