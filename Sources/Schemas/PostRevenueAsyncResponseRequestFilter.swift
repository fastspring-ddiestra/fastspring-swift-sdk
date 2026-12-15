import Foundation

public struct PostRevenueAsyncResponseRequestFilter: Codable, Hashable, Sendable {
    /// Start date (YYYY-MM-DD) for the reporting range.
    public let startDate: CalendarDate?
    /// End date (YYYY-MM-DD) for the reporting range.
    public let endDate: CalendarDate?
    /// Last update reference date (YYYY-MM-DD).
    public let syncDate: CalendarDate?
    /// List of product names to filter by.
    public let productNames: [String]?
    /// List of product paths to filter the report by.
    public let productPaths: [String]?
    /// The country code in 2-letter ISO format.
    public let countryIso: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        startDate: CalendarDate? = nil,
        endDate: CalendarDate? = nil,
        syncDate: CalendarDate? = nil,
        productNames: [String]? = nil,
        productPaths: [String]? = nil,
        countryIso: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.startDate = startDate
        self.endDate = endDate
        self.syncDate = syncDate
        self.productNames = productNames
        self.productPaths = productPaths
        self.countryIso = countryIso
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.startDate = try container.decodeIfPresent(CalendarDate.self, forKey: .startDate)
        self.endDate = try container.decodeIfPresent(CalendarDate.self, forKey: .endDate)
        self.syncDate = try container.decodeIfPresent(CalendarDate.self, forKey: .syncDate)
        self.productNames = try container.decodeIfPresent([String].self, forKey: .productNames)
        self.productPaths = try container.decodeIfPresent([String].self, forKey: .productPaths)
        self.countryIso = try container.decodeIfPresent([String].self, forKey: .countryIso)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.startDate, forKey: .startDate)
        try container.encodeIfPresent(self.endDate, forKey: .endDate)
        try container.encodeIfPresent(self.syncDate, forKey: .syncDate)
        try container.encodeIfPresent(self.productNames, forKey: .productNames)
        try container.encodeIfPresent(self.productPaths, forKey: .productPaths)
        try container.encodeIfPresent(self.countryIso, forKey: .countryIso)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case startDate
        case endDate
        case syncDate
        case productNames
        case productPaths
        case countryIso = "countryISO"
    }
}