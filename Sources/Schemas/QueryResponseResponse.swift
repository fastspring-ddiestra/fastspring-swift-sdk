import Foundation

public struct QueryResponseResponse: Codable, Hashable, Sendable {
    /// Total number of matching cancel survey records.
    public let totalRecords: Int?
    /// Number of pages based on totalRecords and page size.
    public let totalPages: Int?
    /// List of cancel survey responses.
    public let surveys: [QueryResponseResponseSurveysItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        totalRecords: Int? = nil,
        totalPages: Int? = nil,
        surveys: [QueryResponseResponseSurveysItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.totalRecords = totalRecords
        self.totalPages = totalPages
        self.surveys = surveys
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.totalRecords = try container.decodeIfPresent(Int.self, forKey: .totalRecords)
        self.totalPages = try container.decodeIfPresent(Int.self, forKey: .totalPages)
        self.surveys = try container.decodeIfPresent([QueryResponseResponseSurveysItem].self, forKey: .surveys)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.totalRecords, forKey: .totalRecords)
        try container.encodeIfPresent(self.totalPages, forKey: .totalPages)
        try container.encodeIfPresent(self.surveys, forKey: .surveys)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case totalRecords
        case totalPages
        case surveys
    }
}