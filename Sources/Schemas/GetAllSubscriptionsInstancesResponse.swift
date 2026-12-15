import Foundation

/// Response schema for listing subscriptions.
///
/// The `subscriptions` array has two possible shapes depending on whether
/// query parameters were supplied on the request:
///
/// - **No query params** — `subscriptions` is an array of subscription
///   ID strings. Pagination fields (`page`, `limit`, `total`) are absent.
/// - **With one or more filters** (`accountId`, `status`, `event`,
///   `products`, `scope`, `begin`/`end`, `page`, `limit`) — each item is a
///   full subscription object (same shape as `GetASubscriptionResponse`),
///   and the pagination fields are populated.
///
/// Consumers should inspect each `subscriptions[i]` element at runtime
/// and branch on whether it is a string or an object.
public struct GetAllSubscriptionsInstancesResponse: Codable, Hashable, Sendable {
    /// The action performed by the API call.
    public let action: String?
    /// The result of the API request (e.g., success or error).
    public let result: String?
    /// Current page number. Only returned when the request included query parameters.
    public let page: Int?
    /// Maximum number of results per page. Only returned when the request included query parameters.
    public let limit: Int?
    /// The next page number of results, or `null` if no additional pages are available.
    public let nextPage: Nullable<Int>?
    /// Total number of subscriptions matching the filter. Only returned when the request included query parameters.
    public let total: Int?
    /// Either a list of subscription ID strings (when the call was made
    /// with no query parameters) or a list of full subscription objects
    /// (when the call was made with one or more filter parameters).
    public let subscriptions: [GetAllSubscriptionsInstancesResponseSubscriptionsItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String? = nil,
        result: String? = nil,
        page: Int? = nil,
        limit: Int? = nil,
        nextPage: Nullable<Int>? = nil,
        total: Int? = nil,
        subscriptions: [GetAllSubscriptionsInstancesResponseSubscriptionsItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.result = result
        self.page = page
        self.limit = limit
        self.nextPage = nextPage
        self.total = total
        self.subscriptions = subscriptions
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.page = try container.decodeIfPresent(Int.self, forKey: .page)
        self.limit = try container.decodeIfPresent(Int.self, forKey: .limit)
        self.nextPage = try container.decodeNullableIfPresent(Int.self, forKey: .nextPage)
        self.total = try container.decodeIfPresent(Int.self, forKey: .total)
        self.subscriptions = try container.decodeIfPresent([GetAllSubscriptionsInstancesResponseSubscriptionsItem].self, forKey: .subscriptions)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.page, forKey: .page)
        try container.encodeIfPresent(self.limit, forKey: .limit)
        try container.encodeNullableIfPresent(self.nextPage, forKey: .nextPage)
        try container.encodeIfPresent(self.total, forKey: .total)
        try container.encodeIfPresent(self.subscriptions, forKey: .subscriptions)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case result
        case page
        case limit
        case nextPage
        case total
        case subscriptions
    }
}