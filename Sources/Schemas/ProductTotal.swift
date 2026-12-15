import Foundation

/// Item total including applicable taxes in the group currency.
public struct ProductTotal: Codable, Hashable, Sendable {
    /// Total amount for the item.
    public let total: Double?
    /// Localized display string for the item total.
    public let totalDisplay: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        total: Double? = nil,
        totalDisplay: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.total = total
        self.totalDisplay = totalDisplay
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.total = try container.decodeIfPresent(Double.self, forKey: .total)
        self.totalDisplay = try container.decodeIfPresent(String.self, forKey: .totalDisplay)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.total, forKey: .total)
        try container.encodeIfPresent(self.totalDisplay, forKey: .totalDisplay)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case total
        case totalDisplay
    }
}