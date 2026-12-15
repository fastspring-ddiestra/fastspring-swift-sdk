import Foundation

/// Snapshot of an add-on product.
public struct AddonSnapshot: Codable, Hashable, Sendable {
    /// Display name of the add-on.
    public let display: String?
    /// Product path ID of the add-on.
    public let product: String?
    /// Formatted price of the add-on.
    public let priceDisplay: String?
    /// Formatted prorated charge for the add-on.
    public let proratedItemChargeDisplay: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        display: String? = nil,
        product: String? = nil,
        priceDisplay: String? = nil,
        proratedItemChargeDisplay: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.display = display
        self.product = product
        self.priceDisplay = priceDisplay
        self.proratedItemChargeDisplay = proratedItemChargeDisplay
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.display = try container.decodeIfPresent(String.self, forKey: .display)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.priceDisplay = try container.decodeIfPresent(String.self, forKey: .priceDisplay)
        self.proratedItemChargeDisplay = try container.decodeIfPresent(String.self, forKey: .proratedItemChargeDisplay)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.display, forKey: .display)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeIfPresent(self.priceDisplay, forKey: .priceDisplay)
        try container.encodeIfPresent(self.proratedItemChargeDisplay, forKey: .proratedItemChargeDisplay)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case display
        case product
        case priceDisplay
        case proratedItemChargeDisplay
    }
}