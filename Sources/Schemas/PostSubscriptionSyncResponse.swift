import Foundation

public struct PostSubscriptionSyncResponse: Codable, Hashable, Sendable {
    /// Total number of rows in the report, across all pages.
    public let totalRows: Int?
    public let report: [PostSubscriptionSyncResponseReportItem]?
    public let request: PostSubscriptionSyncResponseRequest?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        totalRows: Int? = nil,
        report: [PostSubscriptionSyncResponseReportItem]? = nil,
        request: PostSubscriptionSyncResponseRequest? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.totalRows = totalRows
        self.report = report
        self.request = request
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.totalRows = try container.decodeIfPresent(Int.self, forKey: .totalRows)
        self.report = try container.decodeIfPresent([PostSubscriptionSyncResponseReportItem].self, forKey: .report)
        self.request = try container.decodeIfPresent(PostSubscriptionSyncResponseRequest.self, forKey: .request)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.totalRows, forKey: .totalRows)
        try container.encodeIfPresent(self.report, forKey: .report)
        try container.encodeIfPresent(self.request, forKey: .request)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case totalRows
        case report
        case request
    }
}