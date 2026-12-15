import Foundation

public final class EventsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Returns a list of processed events within a specific time range.
    ///
    /// ```swift
    /// import Foundation
    /// import DFS
    ///
    /// private func main() async throws {
    ///     let client = DFSClient(
    ///         username: "<username>",
    ///         password: "<password>"
    ///     )
    ///
    ///     _ = try await client.events.listProcessed(
    ///         begin: CalendarDate("2025-01-01")!,
    ///         end: CalendarDate("2025-01-31")!
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter days: The number of days for which the data is requested, with a maximum of 30 days. The /events endpoint does not return events that are more than 30 days old. Send either `days` or `begin`; when `days` is present it takes precedence and `begin`/`end` are ignored. Without either, the API returns 200 with `result` `error` ("Begin required.").
    /// - Parameter begin: Filter boundary date. Accepts two formats:
    /// - Date string: YYYY-MM-DD (e.g., 2025-01-15)
    /// - Epoch milliseconds: Unix timestamp in milliseconds (e.g., 1705276800000)
    /// - Parameter end: Filter boundary date. Accepts two formats:
    /// - Date string: YYYY-MM-DD (e.g., 2025-01-15)
    /// - Epoch milliseconds: Unix timestamp in milliseconds (e.g., 1705276800000)
    /// - Parameter webhook: Filter events by webhook endpoint ID
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listProcessed(days: Int? = nil, begin: CalendarDate? = nil, end: CalendarDate? = nil, webhook: String? = nil, requestOptions: RequestOptions? = nil) async throws -> GetEventsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/events/processed",
            queryParams: [
                "days": days.map { .int($0) }, 
                "begin": begin.map { .calendarDate($0) }, 
                "end": end.map { .calendarDate($0) }, 
                "webhook": webhook.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetEventsResponse.self
        )
    }

    /// Returns a list of unprocessed events within a specific time range.
    ///
    /// After you retrieve a missed event, you can mark it as processed by posting to the `/events` endpoint.  
    ///
    /// ```swift
    /// import Foundation
    /// import DFS
    ///
    /// private func main() async throws {
    ///     let client = DFSClient(
    ///         username: "<username>",
    ///         password: "<password>"
    ///     )
    ///
    ///     _ = try await client.events.listUnprocessed(
    ///         begin: CalendarDate("2025-01-01")!,
    ///         end: CalendarDate("2025-01-31")!
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter days: The number of days for which the data is requested, with a maximum of 30 days. The /events endpoint does not return events that are more than 30 days old. Send either `days` or `begin`; when `days` is present it takes precedence and `begin`/`end` are ignored. Without either, the API returns 200 with `result` `error` ("Begin required.").
    /// - Parameter begin: Filter boundary date. Accepts two formats:
    /// - Date string: YYYY-MM-DD (e.g., 2025-01-15)
    /// - Epoch milliseconds: Unix timestamp in milliseconds (e.g., 1705276800000)
    /// - Parameter end: Filter boundary date. Accepts two formats:
    /// - Date string: YYYY-MM-DD (e.g., 2025-01-15)
    /// - Epoch milliseconds: Unix timestamp in milliseconds (e.g., 1705276800000)
    /// - Parameter webhook: Filter events by webhook endpoint ID
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listUnprocessed(days: Int? = nil, begin: CalendarDate? = nil, end: CalendarDate? = nil, webhook: String? = nil, requestOptions: RequestOptions? = nil) async throws -> GetEventsResponseUnprocessed {
        return try await httpClient.performRequest(
            method: .get,
            path: "/events/unprocessed",
            queryParams: [
                "days": days.map { .int($0) }, 
                "begin": begin.map { .calendarDate($0) }, 
                "end": end.map { .calendarDate($0) }, 
                "webhook": webhook.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetEventsResponseUnprocessed.self
        )
    }

    /// Marks an event with the given `event_id` as either **processed** or **unprocessed**.
    ///
    /// ```swift
    /// import Foundation
    /// import DFS
    ///
    /// private func main() async throws {
    ///     let client = DFSClient(
    ///         username: "<username>",
    ///         password: "<password>"
    ///     )
    ///
    ///     _ = try await client.events.update(
    ///         eventId: "ABCDEFGHIJK1LMNOPQR2STUV3WXYZAB",
    ///         request: .init(processed: true)
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter eventId: The unique identifier for the event.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func update(eventId: String, request: Requests.UpdateasingleeventRequest, requestOptions: RequestOptions? = nil) async throws -> EventsUpdateResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/events/\(eventId)",
            body: request,
            requestOptions: requestOptions,
            responseType: EventsUpdateResponse.self
        )
    }
}