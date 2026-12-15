import Foundation

public struct ListAllQuotesResponseEmbeddedQuotesItemItemsItemNotificationsItemIntervalsItem: Codable, Hashable, Sendable {
    /// Unit of interval (day, week, etc.).
    public let intervalUnit: String?
    /// Length of each interval.
    public let intervalLength: Int?
    /// Number of times to repeat, if applicable.
    public let intervalCount: Nullable<Int>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        intervalUnit: String? = nil,
        intervalLength: Int? = nil,
        intervalCount: Nullable<Int>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.intervalUnit = intervalUnit
        self.intervalLength = intervalLength
        self.intervalCount = intervalCount
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.intervalUnit = try container.decodeIfPresent(String.self, forKey: .intervalUnit)
        self.intervalLength = try container.decodeIfPresent(Int.self, forKey: .intervalLength)
        self.intervalCount = try container.decodeNullableIfPresent(Int.self, forKey: .intervalCount)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.intervalUnit, forKey: .intervalUnit)
        try container.encodeIfPresent(self.intervalLength, forKey: .intervalLength)
        try container.encodeNullableIfPresent(self.intervalCount, forKey: .intervalCount)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case intervalUnit
        case intervalLength
        case intervalCount
    }
}