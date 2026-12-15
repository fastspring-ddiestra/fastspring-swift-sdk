import Foundation

public final class ResponseClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Creates or updates a cancel survey for a subscription.
    ///
    /// Either `reasonId` or `reasonName` can be provided, but `reasonId` takes precedence. 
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
    ///     _ = try await client.subscriptions.cancelSurvey.response.create(request: .init(
    ///         subscription: "aBCDE12fGH3iJkL4mNOpqr",
    ///         cancelSurvey: CreateResponseRequestCancelSurvey(
    ///             reasonId: .one
    ///         )
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.CreateResponseRequest, requestOptions: RequestOptions? = nil) async throws -> CreateResponseResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/subscriptions/cancelSurvey/response",
            body: request,
            requestOptions: requestOptions,
            responseType: CreateResponseResponse.self
        )
    }

    /// Returns a paginated list of cancel survey responses submitted within a specific date range.
    ///
    /// Results can be filtered by `startDate`, `endDate`, and optionally by `productPath`.
    ///
    /// Supports sorting by `creationTime` or `reasonId`, in ascending or descending order.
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
    ///     _ = try await client.subscriptions.cancelSurvey.response.query(request: .init(
    ///         startDate: try! Date("2025-01-01T00:00:00Z", strategy: .iso8601),
    ///         endDate: try! Date("2026-01-31T23:59:59Z", strategy: .iso8601),
    ///         pagination: QueryResponseRequestPagination(
    ///             limit: 30,
    ///             offset: 0
    ///         )
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func query(request: Requests.QueryResponseRequest, requestOptions: RequestOptions? = nil) async throws -> QueryResponseResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/subscriptions/cancelSurvey/response/query",
            body: request,
            requestOptions: requestOptions,
            responseType: QueryResponseResponse.self
        )
    }
}