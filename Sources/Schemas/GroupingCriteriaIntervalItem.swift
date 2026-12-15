import Foundation

public struct GroupingCriteriaIntervalItem: Codable, Hashable, Sendable {
    /// The interval unit.
    public let unit: String?
    /// The interval length.
    public let length: Int?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        unit: String? = nil,
        length: Int? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.unit = unit
        self.length = length
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.unit = try container.decodeIfPresent(String.self, forKey: .unit)
        self.length = try container.decodeIfPresent(Int.self, forKey: .length)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.unit, forKey: .unit)
        try container.encodeIfPresent(self.length, forKey: .length)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case unit
        case length
    }
}