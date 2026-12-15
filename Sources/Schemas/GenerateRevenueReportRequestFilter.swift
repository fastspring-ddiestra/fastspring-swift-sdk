import Foundation

public struct GenerateRevenueReportRequestFilter: Codable, Hashable, Sendable {
    /// Start date (YYYY-MM-DD) for the reporting range.
    public let startDate: CalendarDate
    /// End date (YYYY-MM-DD) for the reporting range.
    public let endDate: CalendarDate
    /// List of 2-letter country codes to filter the report by.
    public let countryIso: [String]?
    /// List of product names to filter the report by.
    public let productNames: [String]?
    /// List of product paths to filter the report by.
    public let productPaths: [String]?
    /// List of segment identifiers to filter the report by.
    public let segments: [String]?
    /// Last update reference date (YYYY-MM-DD).
    public let syncDate: CalendarDate?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        startDate: CalendarDate,
        endDate: CalendarDate,
        countryIso: [String]? = nil,
        productNames: [String]? = nil,
        productPaths: [String]? = nil,
        segments: [String]? = nil,
        syncDate: CalendarDate? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.startDate = startDate
        self.endDate = endDate
        self.countryIso = countryIso
        self.productNames = productNames
        self.productPaths = productPaths
        self.segments = segments
        self.syncDate = syncDate
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.startDate = try container.decode(CalendarDate.self, forKey: .startDate)
        self.endDate = try container.decode(CalendarDate.self, forKey: .endDate)
        self.countryIso = try container.decodeIfPresent([String].self, forKey: .countryIso)
        self.productNames = try container.decodeIfPresent([String].self, forKey: .productNames)
        self.productPaths = try container.decodeIfPresent([String].self, forKey: .productPaths)
        self.segments = try container.decodeIfPresent([String].self, forKey: .segments)
        self.syncDate = try container.decodeIfPresent(CalendarDate.self, forKey: .syncDate)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.startDate, forKey: .startDate)
        try container.encode(self.endDate, forKey: .endDate)
        try container.encodeIfPresent(self.countryIso, forKey: .countryIso)
        try container.encodeIfPresent(self.productNames, forKey: .productNames)
        try container.encodeIfPresent(self.productPaths, forKey: .productPaths)
        try container.encodeIfPresent(self.segments, forKey: .segments)
        try container.encodeIfPresent(self.syncDate, forKey: .syncDate)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case startDate
        case endDate
        case countryIso = "countryISO"
        case productNames
        case productPaths
        case segments
        case syncDate
    }
}