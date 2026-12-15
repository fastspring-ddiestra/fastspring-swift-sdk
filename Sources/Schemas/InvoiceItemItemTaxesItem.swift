import Foundation

public struct InvoiceItemItemTaxesItem: Codable, Hashable, Sendable {
    /// Tax line ID.
    public let id: String?
    /// ID of the invoice item this tax applies to.
    public let itemId: String?
    /// Amount of tax applied.
    public let value: Double?
    /// Tax rate percentage.
    public let taxRate: Double?
    /// Whether tax was calculated from gross.
    public let fromGross: Bool?
    /// Optional tax line description.
    public let description: String?
    /// Type of tax applied.
    public let taxType: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        itemId: String? = nil,
        value: Double? = nil,
        taxRate: Double? = nil,
        fromGross: Bool? = nil,
        description: String? = nil,
        taxType: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.itemId = itemId
        self.value = value
        self.taxRate = taxRate
        self.fromGross = fromGross
        self.description = description
        self.taxType = taxType
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.itemId = try container.decodeIfPresent(String.self, forKey: .itemId)
        self.value = try container.decodeIfPresent(Double.self, forKey: .value)
        self.taxRate = try container.decodeIfPresent(Double.self, forKey: .taxRate)
        self.fromGross = try container.decodeIfPresent(Bool.self, forKey: .fromGross)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.taxType = try container.decodeIfPresent(String.self, forKey: .taxType)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.itemId, forKey: .itemId)
        try container.encodeIfPresent(self.value, forKey: .value)
        try container.encodeIfPresent(self.taxRate, forKey: .taxRate)
        try container.encodeIfPresent(self.fromGross, forKey: .fromGross)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encodeIfPresent(self.taxType, forKey: .taxType)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case itemId
        case value
        case taxRate
        case fromGross
        case description
        case taxType
    }
}