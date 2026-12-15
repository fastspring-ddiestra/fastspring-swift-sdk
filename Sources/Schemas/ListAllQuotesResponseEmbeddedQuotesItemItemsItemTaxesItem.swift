import Foundation

public struct ListAllQuotesResponseEmbeddedQuotesItemItemsItemTaxesItem: Codable, Hashable, Sendable {
    /// Tax amount for this item.
    public let taxValue: Double?
    /// Total taxable amount for this item.
    public let totalTaxable: Double?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        taxValue: Double? = nil,
        totalTaxable: Double? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.taxValue = taxValue
        self.totalTaxable = totalTaxable
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.taxValue = try container.decodeIfPresent(Double.self, forKey: .taxValue)
        self.totalTaxable = try container.decodeIfPresent(Double.self, forKey: .totalTaxable)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.taxValue, forKey: .taxValue)
        try container.encodeIfPresent(self.totalTaxable, forKey: .totalTaxable)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case taxValue
        case totalTaxable
    }
}