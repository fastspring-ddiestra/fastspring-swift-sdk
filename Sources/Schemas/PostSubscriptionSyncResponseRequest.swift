import Foundation

public struct PostSubscriptionSyncResponseRequest: Codable, Hashable, Sendable {
    /// Filter conditions that were applied to generate the report.
    public let filter: PostSubscriptionSyncResponseRequestFilter?
    /// Columns to include in the subscription report (if specified).
    public let reportColumns: [String]?
    /// Number of records to return per page.
    public let pageCount: Int?
    /// Specifies the page number of results to be returned.
    public let pageNumber: Int?
    /// Indicates if the report generation was requested asynchronously.
    public let async: Bool?
    /// List of emails to notify upon job completion.
    public let notificationEmails: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        filter: PostSubscriptionSyncResponseRequestFilter? = nil,
        reportColumns: [String]? = nil,
        pageCount: Int? = nil,
        pageNumber: Int? = nil,
        async: Bool? = nil,
        notificationEmails: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.filter = filter
        self.reportColumns = reportColumns
        self.pageCount = pageCount
        self.pageNumber = pageNumber
        self.async = async
        self.notificationEmails = notificationEmails
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.filter = try container.decodeIfPresent(PostSubscriptionSyncResponseRequestFilter.self, forKey: .filter)
        self.reportColumns = try container.decodeIfPresent([String].self, forKey: .reportColumns)
        self.pageCount = try container.decodeIfPresent(Int.self, forKey: .pageCount)
        self.pageNumber = try container.decodeIfPresent(Int.self, forKey: .pageNumber)
        self.async = try container.decodeIfPresent(Bool.self, forKey: .async)
        self.notificationEmails = try container.decodeIfPresent([String].self, forKey: .notificationEmails)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.filter, forKey: .filter)
        try container.encodeIfPresent(self.reportColumns, forKey: .reportColumns)
        try container.encodeIfPresent(self.pageCount, forKey: .pageCount)
        try container.encodeIfPresent(self.pageNumber, forKey: .pageNumber)
        try container.encodeIfPresent(self.async, forKey: .async)
        try container.encodeIfPresent(self.notificationEmails, forKey: .notificationEmails)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case filter
        case reportColumns
        case pageCount
        case pageNumber
        case async
        case notificationEmails
    }
}