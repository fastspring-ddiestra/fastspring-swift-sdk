import Foundation

/// Filter conditions that were applied to generate the report.
public struct PostSubscriptionSyncResponseRequestFilter: Codable, Hashable, Sendable {
    /// Start date (YYYY-MM-DD) for the reporting range.
    public let startDate: CalendarDate?
    /// End date (YYYY-MM-DD) for the reporting range.
    public let endDate: CalendarDate?
    /// List of product names to filter the report by.
    public let productNames: [String]?
    /// List of country names to filter the report by.
    public let countryNames: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        startDate: CalendarDate? = nil,
        endDate: CalendarDate? = nil,
        productNames: [String]? = nil,
        countryNames: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.startDate = startDate
        self.endDate = endDate
        self.productNames = productNames
        self.countryNames = countryNames
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.startDate = try container.decodeIfPresent(CalendarDate.self, forKey: .startDate)
        self.endDate = try container.decodeIfPresent(CalendarDate.self, forKey: .endDate)
        self.productNames = try container.decodeIfPresent([String].self, forKey: .productNames)
        self.countryNames = try container.decodeIfPresent([String].self, forKey: .countryNames)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.startDate, forKey: .startDate)
        try container.encodeIfPresent(self.endDate, forKey: .endDate)
        try container.encodeIfPresent(self.productNames, forKey: .productNames)
        try container.encodeIfPresent(self.countryNames, forKey: .countryNames)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case startDate
        case endDate
        case productNames
        case countryNames
    }
}