import Foundation

public struct GetEventsResponseUnprocessed: Codable, Hashable, Sendable {
    /// The action performed by the API.
    public let action: String?
    /// The result of the action (e.g., success or error).
    public let result: String?
    /// Current page of results, if pagination is used.
    public let page: Int?
    /// Maximum number of results per page, if pagination is used.
    public let limit: Int?
    /// The next page number of results returned.
    public let nextPage: Int?
    /// Total number of events returned in the response.
    public let total: Int?
    /// List of events returned by the API.
    public let events: [GetEventsResponseUnprocessedEventsItem]?
    /// Detailed data related to each event, repeating the structure of the 'events' object.
    public let data: [GetEventsResponseUnprocessedDataItem]?
    /// Indicates if there are more results available. The response will return up to 25 unique events. If there are more than 25 results, the return contains a "more" attribute.
    public let more: Bool?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String? = nil,
        result: String? = nil,
        page: Int? = nil,
        limit: Int? = nil,
        nextPage: Int? = nil,
        total: Int? = nil,
        events: [GetEventsResponseUnprocessedEventsItem]? = nil,
        data: [GetEventsResponseUnprocessedDataItem]? = nil,
        more: Bool? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.result = result
        self.page = page
        self.limit = limit
        self.nextPage = nextPage
        self.total = total
        self.events = events
        self.data = data
        self.more = more
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.page = try container.decodeIfPresent(Int.self, forKey: .page)
        self.limit = try container.decodeIfPresent(Int.self, forKey: .limit)
        self.nextPage = try container.decodeIfPresent(Int.self, forKey: .nextPage)
        self.total = try container.decodeIfPresent(Int.self, forKey: .total)
        self.events = try container.decodeIfPresent([GetEventsResponseUnprocessedEventsItem].self, forKey: .events)
        self.data = try container.decodeIfPresent([GetEventsResponseUnprocessedDataItem].self, forKey: .data)
        self.more = try container.decodeIfPresent(Bool.self, forKey: .more)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.page, forKey: .page)
        try container.encodeIfPresent(self.limit, forKey: .limit)
        try container.encodeIfPresent(self.nextPage, forKey: .nextPage)
        try container.encodeIfPresent(self.total, forKey: .total)
        try container.encodeIfPresent(self.events, forKey: .events)
        try container.encodeIfPresent(self.data, forKey: .data)
        try container.encodeIfPresent(self.more, forKey: .more)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case result
        case page
        case limit
        case nextPage
        case total
        case events
        case data
        case more
    }
}