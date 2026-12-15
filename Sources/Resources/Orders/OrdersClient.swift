import Foundation

public final class OrdersClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Returns a list of your orders by order ID.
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
    ///     _ = try await client.orders.list(
    ///         begin: CalendarDate("2025-01-01")!,
    ///         end: CalendarDate("2025-01-31")!,
    ///         products: "furious-falcon"
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter begin: Filters results to include transactions after the specified begin date (in YYYY-MM-DD format). Must be at least one day before the specified end date.
    /// - Parameter days: Filters results to include transactions within a certain time frame.
    /// - Parameter end: Filters results to include transactions before the specified end date (in YYYY-MM-DD format).
    /// - Parameter limit: Limits the number of order records returned per page (default is 50 records).
    /// - Parameter page: Specifies the page number of results to be returned; used together with limit to control pagination.
    /// - Parameter products: Filters results to include only transactions involving the specified product path(s).
    /// - Parameter rebill: Filters results to include or exclude subscription rebill transactions.
    /// 
    /// If `true`, the results will include subscription rebill transactions.
    /// 
    /// If `false`, the results will exclude subscription rebill transactions.
    /// - Parameter returns: Filters results to include orders with or without returns; response includes returns array with return IDs where applicable.
    /// - Parameter scope: Filters results to include live transactions, test transactions, or both.
    /// - Parameter status: Filters results by transaction status.
    /// 
    /// `completed` = successful orders
    /// 
    /// `canceled` = declined orders
    /// 
    /// `failed` = transaction failed to complete
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(begin: CalendarDate? = nil, days: Int? = nil, end: CalendarDate? = nil, limit: Int? = nil, page: Int? = nil, products: String? = nil, rebill: Bool? = nil, returns: Bool? = nil, scope: ListOrdersRequestScope? = nil, status: ListOrdersRequestStatus? = nil, requestOptions: RequestOptions? = nil) async throws -> GetAllOrders {
        return try await httpClient.performRequest(
            method: .get,
            path: "/orders",
            queryParams: [
                "begin": begin.map { .calendarDate($0) }, 
                "days": days.map { .int($0) }, 
                "end": end.map { .calendarDate($0) }, 
                "limit": limit.map { .int($0) }, 
                "page": page.map { .int($0) }, 
                "products": products.map { .string($0) }, 
                "rebill": rebill.map { .bool($0) }, 
                "returns": returns.map { .bool($0) }, 
                "scope": scope.map { .string($0.rawValue) }, 
                "status": status.map { .string($0.rawValue) }
            ],
            requestOptions: requestOptions,
            responseType: GetAllOrders.self
        )
    }

    /// Updates order tags and attributes.
    ///
    /// Active subscriptions with these attributes will automatically update to reflect the new tags and attributes.      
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
    ///     _ = try await client.orders.update(request: .init(orders: [
    ///         UpdateOrderTagsRequestOrdersItem(
    ///             order: "abcDEFgHiJklM1N-3OP9q"
    ///         )
    ///     ]))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func update(request: Requests.UpdateOrderTagsRequest, requestOptions: RequestOptions? = nil) async throws -> UpdateOrderTagsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/orders",
            body: request,
            requestOptions: requestOptions,
            responseType: UpdateOrderTagsResponse.self
        )
    }

    /// Retrieves the details of an order with the given `order_id`.
    ///
    /// If you specify multiple order IDs in the request, the response will return an array with each order object.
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
    ///     _ = try await client.orders.retrieve(orderId: "abcDEFgHiJklM1N-3OP9q")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter orderId: Unique identifier for the order.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(orderId: String, requestOptions: RequestOptions? = nil) async throws -> GetOrdersById {
        return try await httpClient.performRequest(
            method: .get,
            path: "/orders/\(orderId)",
            requestOptions: requestOptions,
            responseType: GetOrdersById.self
        )
    }
}