import Foundation

/// Wrapper object for preview results with pagination and pricing mode metadata.
public struct TaxResponse: Codable, Hashable, Sendable {
    /// Action identifier for the operation.
    public let action: String?
    /// Outcome of the operation.
    public let result: String?
    /// Current page number.
    public let page: Int?
    /// Page size limit.
    public let limit: Int?
    /// Total number of items across all result pages.
    public let totalItems: Int?
    /// Total number of pages available.
    public let totalPages: Int?
    /// Pricing mode used when previewing totals.
    public let priceMode: String?
    /// Per-region results corresponding to request groups.
    public let results: [TaxResult]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String? = nil,
        result: String? = nil,
        page: Int? = nil,
        limit: Int? = nil,
        totalItems: Int? = nil,
        totalPages: Int? = nil,
        priceMode: String? = nil,
        results: [TaxResult]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.result = result
        self.page = page
        self.limit = limit
        self.totalItems = totalItems
        self.totalPages = totalPages
        self.priceMode = priceMode
        self.results = results
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.page = try container.decodeIfPresent(Int.self, forKey: .page)
        self.limit = try container.decodeIfPresent(Int.self, forKey: .limit)
        self.totalItems = try container.decodeIfPresent(Int.self, forKey: .totalItems)
        self.totalPages = try container.decodeIfPresent(Int.self, forKey: .totalPages)
        self.priceMode = try container.decodeIfPresent(String.self, forKey: .priceMode)
        self.results = try container.decodeIfPresent([TaxResult].self, forKey: .results)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.page, forKey: .page)
        try container.encodeIfPresent(self.limit, forKey: .limit)
        try container.encodeIfPresent(self.totalItems, forKey: .totalItems)
        try container.encodeIfPresent(self.totalPages, forKey: .totalPages)
        try container.encodeIfPresent(self.priceMode, forKey: .priceMode)
        try container.encodeIfPresent(self.results, forKey: .results)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case result
        case page
        case limit
        case totalItems
        case totalPages
        case priceMode
        case results
    }
}