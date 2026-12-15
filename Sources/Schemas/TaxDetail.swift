import Foundation

/// Applied tax details for the item.
public struct TaxDetail: Codable, Hashable, Sendable {
    /// Jurisdiction used to determine the rate (e.g., country or state).
    public let jurisdiction: String?
    /// Tax category code used when calculating the rule.
    public let taxCode: String?
    /// Type of tax applied.
    public let taxType: String?
    /// Decimal tax rate applied.
    public let taxRate: Double?
    /// Percentage tax rate applied.
    public let taxPercent: Double?
    /// Calculated tax amount.
    public let taxPrice: Double?
    /// Localized display string for the tax amount.
    public let taxPriceDisplay: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        jurisdiction: String? = nil,
        taxCode: String? = nil,
        taxType: String? = nil,
        taxRate: Double? = nil,
        taxPercent: Double? = nil,
        taxPrice: Double? = nil,
        taxPriceDisplay: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.jurisdiction = jurisdiction
        self.taxCode = taxCode
        self.taxType = taxType
        self.taxRate = taxRate
        self.taxPercent = taxPercent
        self.taxPrice = taxPrice
        self.taxPriceDisplay = taxPriceDisplay
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.jurisdiction = try container.decodeIfPresent(String.self, forKey: .jurisdiction)
        self.taxCode = try container.decodeIfPresent(String.self, forKey: .taxCode)
        self.taxType = try container.decodeIfPresent(String.self, forKey: .taxType)
        self.taxRate = try container.decodeIfPresent(Double.self, forKey: .taxRate)
        self.taxPercent = try container.decodeIfPresent(Double.self, forKey: .taxPercent)
        self.taxPrice = try container.decodeIfPresent(Double.self, forKey: .taxPrice)
        self.taxPriceDisplay = try container.decodeIfPresent(String.self, forKey: .taxPriceDisplay)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.jurisdiction, forKey: .jurisdiction)
        try container.encodeIfPresent(self.taxCode, forKey: .taxCode)
        try container.encodeIfPresent(self.taxType, forKey: .taxType)
        try container.encodeIfPresent(self.taxRate, forKey: .taxRate)
        try container.encodeIfPresent(self.taxPercent, forKey: .taxPercent)
        try container.encodeIfPresent(self.taxPrice, forKey: .taxPrice)
        try container.encodeIfPresent(self.taxPriceDisplay, forKey: .taxPriceDisplay)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case jurisdiction
        case taxCode
        case taxType
        case taxRate
        case taxPercent
        case taxPrice
        case taxPriceDisplay
    }
}